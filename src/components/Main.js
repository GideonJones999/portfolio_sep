import React from "react";
import "../styles/Common.scss";
import "../styles/MainPage.scss";
import * as Icon from "react-feather";

function Main() {
  return (
    <div className="app-container">
      <div className="all-content">
        <h1> Gideon Jones </h1>
        <div id="main-content">
          <img src="photos/ProfilePic.jpg" alt="Gideon's Profile Picture" />
          <div>
            <ul>
              <li>
                <a
                  target="_blank"
                  rel="noreferrer"
                  href="https://www.linkedin.com/in/gideon-jones/"
                >
                  <Icon.Linkedin />
                  <p className="descriptionText">LinkedIn</p>
                </a>
              </li>
              <li>
                <a href="mailto:gideon.w.jones@gmail.com">
                  <Icon.Mail />
                  <p className="descriptionText">E-mail</p>
                </a>
              </li>
              <li id="personal-github">
                <a
                  target="_blank"
                  rel="noreferrer"
                  href="https://github.com/GideonJones999"
                >
                  <Icon.GitHub />
                  <p className="descriptionText">Personal</p>
                </a>
              </li>
              <li id="school-github">
                <a
                  target="_blank"
                  rel="noreferrer"
                  href="https://github.com/GideonJonesMTECH"
                >
                  <Icon.GitHub />
                  <p className="descriptionText">MTECH</p>
                </a>
              </li>
              <li>
                <a href="Gideon-Jones-Resume.pdf" target="_blank" rel="noreferrer">
                  <Icon.FileText />
                  <p className="descriptionText">Resume</p>
                </a>
              </li>
            </ul>
          </div>
        </div>
        <p>
          Hey, my name is Gideon! I'm a Full-Stack Software Developer, with
          experience in React, TypeScript, Python, C#, and more. I'm studying
          Software Engineering at BYU, and I recently finished a Software
          Engineering internship at Mindsmith.
          Feel free to take a look around! You can contact me at{" "}
          <a href="mailto:gideon.w.jones@gmail.com">
            {" "}
            gideon.w.jones@gmail.com
          </a>
          . This is my{" "}
          <a
            href="https://github.com/GideonJones999/portfolio_sep"
            target="_blank"
            rel="noreferrer"
          >
            Portfolio
          </a>
          , first made in September of 2023 using React, and now hosted on my own
          home server.
        </p>
      </div>
    </div>
  );
}

export default Main;
