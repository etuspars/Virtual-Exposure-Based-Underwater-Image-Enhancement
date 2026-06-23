classdef ImageProcessingApp < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = private)
        UIFigure        matlab.ui.Figure
        ImageAxes1      matlab.ui.control.UIAxes
        ImageAxes2      matlab.ui.control.UIAxes
        LoadImageButton matlab.ui.control.Button
        ProcessButton   matlab.ui.control.Button
        CurrentImage    % Store the current image data
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: LoadImageButton
        function LoadImageButtonPushed(app, event)
            % Load an image
            [filename, pathname] = uigetfile({'*.jpg;*.png;*.bmp', 'Image Files (*.jpg, *.png, *.bmp)'}, 'Select an image file');
            if filename == 0
                % User canceled
                return;
            end

            % Read the selected image
            app.CurrentImage = imread(fullfile(pathname, filename));

            % Display the image without axes
            imshow(app.CurrentImage, 'Parent', app.ImageAxes1);

            % Hide axes
            app.ImageAxes1.Visible = 'off';
        end

        % Button pushed function: ProcessButton
        function ProcessButtonPushed(app, event)
            % Re-load an image for processing
            [filename, pathname] = uigetfile({'*.jpg;*.png;*.bmp', 'Image Files (*.jpg, *.png, *.bmp)'}, 'Select an image file');
            if filename == 0
                % User canceled
                return;
            end

            % Read the selected image
            processedImage = imread(fullfile(pathname, filename));

            % Display the processed image in the second axes
            imshow(processedImage, 'Parent', app.ImageAxes2);
        end

    end

    % App initialization and construction
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)
            % Create UIFigure
            app.UIFigure = uifigure('Name', '雾霾天气下的图像增强软件', 'Position', [100, 100, 1000, 480]);

            % Create ImageAxes1
            app.ImageAxes1 = uiaxes(app.UIFigure, 'Visible', 'off');
            app.ImageAxes1.Position = [50, 50, 400, 300];

            % Create ImageAxes2
            app.ImageAxes2 = uiaxes(app.UIFigure, 'Visible', 'off');
            app.ImageAxes2.Position = [500, 50, 400, 300];

            % Create LoadImageButton
            app.LoadImageButton = uibutton(app.UIFigure, 'push', 'Text', '加载图像', 'Position', [50, 20, 120, 30], 'ButtonPushedFcn', @(src, event) LoadImageButtonPushed(app, event));

            % Create ProcessButton
            app.ProcessButton = uibutton(app.UIFigure, 'push', 'Text', '处理图像', 'Position', [180, 20, 120, 30], 'ButtonPushedFcn', @(src, event) ProcessButtonPushed(app, event));
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = ImageProcessingApp
            createComponents(app);

            % Register the app with App Designer
            app.registerApp(app.UIFigure);

            if nargout == 0
                clear app;
            end
        end

    end
end
