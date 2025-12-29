from firebase_functions import https_fn
from firebase_admin import initialize_app
import gradio as gr
from app import create_demo

initialize_app()

def create_app():
    demo = create_demo()
    # Mount Gradio app to root path
    return gr.mount_gradio_app(demo, path="/")

# Request handler for Firebase Functions (Gen 2 / Cloud Run)
@https_fn.on_request()
def bibot(req: https_fn.Request) -> https_fn.Response:
    # This acts as a wrapper. However, Gradio's standard mount 
    # usually expects a FastAPI/Starlette app context.
    # For Cloud Run, we typically expose the ASGI app directly.
    # But for "functions", we have a request handler.
    #
    # WORKAROUND:
    # Since Firebase Gen 2 IS Cloud Run, we can just point the entrypoint 
    # to the ASGI app if we were using a custom Dockerfile.
    # But using `firebase deploy`, it wraps it in functions-framework.
    #
    # We will try to use the functions-framework to serve the wsgi/asgi app.
    # But gradio produces an ASGI app. Functions Framework for Python handles WSGI.
    #
    # If this deployment fails, we MUST fallback to standard "gcloud run deploy"
    # because hosting ASGI (websockets) on Functions Framework is tricky.
    
    return https_fn.Response("Please deploy this using 'gcloud run deploy' or a Docker container. Gradio requires WebSockets and ASGI which are not fully supported in the standard Functions wrapper.")
