process.env.RUNTIME_NODE_MODULES="C:/Program Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1130-87-0_26.1130.87.0_x64__3k8sg7r9htsxt/dependencies/node/node_modules";
import fs from "node:fs/promises";
import {Presentation,PresentationFile, FileBlob} from "@oai/artifact-tool";
import * as u from "file:///C:/Users/12508/.codex/plugins/cache/openai-primary-runtime/presentations/26.1130.10127/skills/presentations/container_tools/artifact_tool_utils.mjs";
import {createHash} from "node:crypto";
const source="D:/lmy-graduate/workspace/docs/mynotes/groupmeeting1223/Build_the_Simulation_Viventi_2slides.pptx",td="D:/lmy-graduate/workspace/docs/mynotes/tmp/connectors1228",sk="C:/Users/12508/.codex/plugins/cache/openai-primary-runtime/presentations/26.1130.10127/skills/presentations/container_tools/",candidatePath=td+"/original-layout.pptx",finalPath="D:/lmy-graduate/workspace/docs/mynotes/groupmeeting1223/低噪声接口选型_原模板版.pptx";
let opt={workspaceDir:"D:/lmy-graduate/workspace/docs/mynotes",candidatePath,finalPath,requestedSlideCount:2,sourceTemplatePath:source,approvedFixedTemplateSlideCount:2,pythonExecutable:"C:/Users/12508/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/python.exe",integrityValidatorPath:sk+"inspect_presentation_package_integrity.py",layoutValidatorPath:sk+"inspect_presentation_layout_geometry.py",layoutArgs:["--expected-slide-size-emu","12192000,6858000","--validate-bullet-geometry"],fontPolicy:{basis:"reference",families:["Arial","Times New Roman"],scriptFonts:{ea:"等线",symbol:"Wingdings"},referencePath:source,referenceSha256:createHash("sha256").update(await fs.readFile(source)).digest("hex")},verifyArtifactToolImport:true,receiptPath:td+"/original-validated.json"};
await u.finalizePresentation(opt);console.log(finalPath);

