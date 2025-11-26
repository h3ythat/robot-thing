using Godot;
using System;
using System.IO.Ports;
public partial class ButtonTest : Node2D
{
	// Called when the node enters the scene tree for the first time.
	SerialPort serialPort;
	Label label;
	ColorPickerButton colorPickerButton;
	public override void _Ready()
	{
		label = GetNode<Label>("Label");
		serialPort = new SerialPort();
		serialPort.PortName = "COM5";
		serialPort.BaudRate = 9600;
		serialPort.Open();
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
		/*if (!serialPort.IsOpen) return;
		string data = serialPort.ReadLine();
		
		if (data != null)
		{


			label.Text = data;
			GD.Print(data);
		}*/
		colorPickerButton = GetNode<ColorPickerButton>("ColorPickerButton");
		serialPort.WriteLine("red" + colorPickerButton.Color.R8);
		serialPort.WriteLine("blue" + colorPickerButton.Color.B8);
		serialPort.WriteLine("green" + colorPickerButton.Color.G8);
	}
}
