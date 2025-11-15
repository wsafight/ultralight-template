#include <AppCore/AppCore.h>

using namespace ultralight;

class MyApp : public LoadListener {
private:
    RefPtr<App> app_;
    RefPtr<Window> window_;
    RefPtr<Overlay> overlay_;

public:
    MyApp() {
        // Create app instance
        Settings settings;
        settings.force_repaint = false;
        Config config;

        app_ = App::Create(settings, config);

        // Create main window
        window_ = Window::Create(app_->main_monitor(), 800, 600, false,
                                 kWindowFlags_Titled | kWindowFlags_Resizable);
        window_->SetTitle("Ultralight Demo App");

        // Create overlay to render HTML content
        overlay_ = Overlay::Create(window_, window_->width(), window_->height(), 0, 0);

        // Load HTML file
        overlay_->view()->LoadURL("file:///assets/index.html");

        // Register this as a load listener
        overlay_->view()->set_load_listener(this);

        // Focus the overlay
        overlay_->Focus();
    }

    virtual ~MyApp() {}

    void Run() {
        app_->Run();
    }

    // LoadListener interface
    virtual void OnFinishLoading(ultralight::View* caller,
                                uint64_t frame_id,
                                bool is_main_frame,
                                const String& url) override {
        // Page loaded successfully
        if (is_main_frame) {
            // You can execute JavaScript here if needed
            // caller->EvaluateScript("console.log('Page loaded!');");
        }
    }

    virtual void OnFailLoading(ultralight::View* caller,
                              uint64_t frame_id,
                              bool is_main_frame,
                              const String& url,
                              const String& description,
                              const String& error_domain,
                              int error_code) override {
        // Handle loading errors
    }

    virtual void OnWindowObjectReady(ultralight::View* caller,
                                    uint64_t frame_id,
                                    bool is_main_frame,
                                    const String& url) override {
        // Window object is ready, you can bind JavaScript callbacks here
    }

    virtual void OnDOMReady(ultralight::View* caller,
                           uint64_t frame_id,
                           bool is_main_frame,
                           const String& url) override {
        // DOM is ready
    }

    virtual void OnUpdateHistory(ultralight::View* caller) override {
        // History updated
    }
};

int main() {
    MyApp app;
    app.Run();
    return 0;
}
