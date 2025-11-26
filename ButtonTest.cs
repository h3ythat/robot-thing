using Godot;
using System;
using System.IO.Ports;
using System.Xml;

[GlobalClass]
public partial class ButtonTest : Node2D
{
	[Export]
	public bool arduinoUse;
	[Export]
	public int xValue = 50;
	[Export]
	public int yValue = 50;
	[Export]
	public bool pressed = false;
	// Called when the node enters the scene tree for the first time.
	SerialPort serialPort;
	Label label;
	ColorPickerButton colorPickerButton;
	public override void _Ready()
	{
		label = GetNode<Label>("Label");
		serialPort = new SerialPort();
		serialPort.PortName = "COM7";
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

		//RGB script 
		/*colorPickerButton = GetNode<ColorPickerButton>("ColorPickerButton");
		serialPort.WriteLine("red" + colorPickerButton.Color.R8);
		serialPort.WriteLine("blue" + colorPickerButton.Color.B8);
		serialPort.WriteLine("green" + colorPickerButton.Color.G8);*/


		if (arduinoUse)
		{
			if (!serialPort.IsOpen) return;
			string data = serialPort.ReadLine();
			if (data != null)
			{
				if (data.StartsWith("X: "))
				{
					string new_str = data.Substring(3);
					xValue = new_str.ToInt();
				}
				if (data.StartsWith("Y: "))
				{
					string new_str = data.Substring(3);
					yValue = new_str.ToInt();
				}
				if (data.StartsWith("pressed"))
				{
					pressed = true;
				}
			}
		}
	}
}
