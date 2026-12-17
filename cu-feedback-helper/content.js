function fillCuFeedback() {
  if (window.__cuFeedbackHelperRan) {
    return;
  }
  window.__cuFeedbackHelperRan = true;

  if (!document.body) {
    console.warn("CU Feedback Helper: page body was not available.");
    return;
  }

  let selectedCount = 0;
  const questions = document.querySelectorAll("fieldset.rating");

  questions.forEach((fieldset) => {
    const radios = [...fieldset.querySelectorAll("input[type='radio']")];
    // Prefer the radio that is itself labeled Excellent. The old check also
    // matched the previous radio, because that radio's next sibling is the
    // Excellent input.
    let excellentOption = radios.find((input) => input.title?.includes("Excellent"));
    if (!excellentOption) {
      excellentOption = radios.find((input) => {
        const sibling = input.nextElementSibling;
        return Boolean(sibling && !sibling.matches("input") && sibling.title?.includes("Excellent"));
      });
    }

    if (!excellentOption) {
      return;
    }

    try {
      if (!excellentOption.checked) {
        excellentOption.click();
      }
      if (!excellentOption.checked) {
        excellentOption.checked = true;
        excellentOption.dispatchEvent(new Event("input", { bubbles: true }));
        excellentOption.dispatchEvent(new Event("change", { bubbles: true }));
      }
    } catch (error) {
      console.warn("CU Feedback Helper: could not select a rating.", error);
    }

    if (excellentOption.checked) {
      selectedCount++;
    }
  });

  console.log(`Selected ${selectedCount} Excellent (5) stars`);

  let pageText = "";
  try {
    pageText = (document.body.innerText ?? document.body.textContent ?? "").toLowerCase();
  } catch (error) {
    console.warn("CU Feedback Helper: could not read the page text.", error);
    pageText = (document.body.textContent || "").toLowerCase();
  }
  const instructorCount = (pageText.match(/instructor|the instructor/g) || []).length;
  const courseCount = (pageText.match(/course/g) || []).length;

  const instructorComments = [
    "The instructor was absolutely fantastic! 🧠💡 Explained everything so clearly — learning felt effortless! 🚀",
    "One of the best instructors I’ve had! Friendly, clear, and always engaging. 🎯💬",
    "Great teaching style — kept the class interactive and super helpful throughout! 👏📘",
    "Amazing energy and passion in every lecture! Truly made a difference! 🔥👨‍🏫",
    "Very supportive and knowledgeable instructor! 🙌 Helped make even tough topics easy!",
    "Instructor made every class count 💡 — full of clarity, examples, and motivation! 💪"
  ];

  const courseComments = [
    "The course content was really well-organized and relevant to real-world applications! 📚✨",
    "Loved the way the course flowed from basics to advanced — very smooth learning journey! 🎓🚀",
    "A very informative and thoughtfully designed course. Would definitely recommend! 🌟👍",
    "The course structure made everything so understandable! Big thumbs up! 👍🧠",
    "Interesting, well-paced, and valuable content — every module was worth it! 💼🔍",
    "Great course experience overall — clear objectives, great material, and fun learning! 🎯📖"
  ];

  const selectedComment =
    instructorCount > courseCount
      ? instructorComments[Math.floor(Math.random() * instructorComments.length)]
      : courseComments[Math.floor(Math.random() * courseComments.length)];

  const commentBox = document.querySelector("#txtcomments");
  let commentFilled = false;
  if (commentBox) {
    commentBox.value = selectedComment;
    commentFilled = true;
    try {
      commentBox.dispatchEvent(new Event("input", { bubbles: true }));
      commentBox.dispatchEvent(new Event("change", { bubbles: true }));
    } catch (error) {
      console.warn("CU Feedback Helper: could not notify the page about the comment.", error);
    }
  }

  const submitBtn = document.querySelector("#SubmitBtn");
  const summary = [];
  if (selectedCount > 0) {
    summary.push(
      `Filled ${selectedCount} rating${selectedCount === 1 ? "" : "s"} with Excellent (5).`
    );
  } else {
    summary.push("Could not find the Excellent (5) ratings on this page.");
  }
  if (commentFilled) {
    summary.push("Added a short comment.");
  } else {
    summary.push("Could not find the comment box.");
  }
  if (!submitBtn) {
    summary.push("Submit button was not found. Review the form and submit it yourself.");
    console.warn("CU Feedback Helper: #SubmitBtn was not found.");
  }

  showConfirmPanel(summary.join(" "), submitBtn);
}

function showConfirmPanel(message, submitBtn) {
  document.getElementById("cu-feedback-helper-panel")?.remove();

  const panel = document.createElement("div");
  panel.id = "cu-feedback-helper-panel";
  panel.setAttribute("role", "dialog");
  panel.setAttribute("aria-label", "CU Feedback Helper");
  Object.assign(panel.style, {
    position: "fixed",
    bottom: "20px",
    right: "20px",
    maxWidth: "280px",
    padding: "14px 18px",
    backgroundColor: "#fff",
    color: "#1a1a1a",
    border: "2px solid #007BFF",
    borderRadius: "12px",
    boxShadow: "0 4px 10px rgba(0, 0, 0, 0.15)",
    zIndex: "2147483646",
    fontFamily: "Arial, sans-serif",
    fontSize: "15px",
    lineHeight: "1.4",
    boxSizing: "border-box",
  });

  const text = document.createElement("p");
  text.style.margin = "0 0 10px";
  const title = document.createElement("strong");
  title.textContent = "Ready to submit your feedback?";
  text.appendChild(title);
  text.appendChild(document.createElement("br"));
  text.appendChild(document.createTextNode(message));
  panel.appendChild(text);

  const buttonStyle = {
    border: "none",
    padding: "8px 14px",
    borderRadius: "6px",
    cursor: "pointer",
    color: "white",
    font: "inherit",
  };

  if (submitBtn) {
    const confirmButton = document.createElement("button");
    confirmButton.type = "button";
    confirmButton.textContent = "Confirm";
    Object.assign(confirmButton.style, buttonStyle, {
      marginRight: "10px",
      backgroundColor: "#28a745",
    });
    confirmButton.addEventListener("click", () => {
      console.log("Feedback submitted from the helper prompt");
      panel.remove();
      submitBtn.click();
    });

    const cancelButton = document.createElement("button");
    cancelButton.type = "button";
    cancelButton.textContent = "Not now";
    Object.assign(cancelButton.style, buttonStyle, { backgroundColor: "#dc3545" });
    cancelButton.addEventListener("click", () => {
      console.log("Submission left to user");
      panel.remove();
    });

    panel.appendChild(confirmButton);
    panel.appendChild(cancelButton);
  } else {
    const dismissButton = document.createElement("button");
    dismissButton.type = "button";
    dismissButton.textContent = "OK";
    Object.assign(dismissButton.style, buttonStyle, { backgroundColor: "#007BFF" });
    dismissButton.addEventListener("click", () => panel.remove());
    panel.appendChild(dismissButton);
  }

  document.body.appendChild(panel);
}

if (document.readyState === "complete") {
  fillCuFeedback();
} else {
  window.addEventListener("load", fillCuFeedback, { once: true });
}
