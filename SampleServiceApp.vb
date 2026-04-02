Imports System.Reflection
Imports System.Timers
Imports log4net

Public Class SampleServiceApp

    Private Shared ReadOnly log As ILog = LogManager.GetLogger(MethodBase.GetCurrentMethod().DeclaringType)
    Private _timer As Timer = New Timer()

    Protected Overrides Sub OnStart(ByVal args() As String)
        ' サービスを開始するコードをここに追加します。このメソッドによって、
        ' サービスが正しく実行されるようになります
        log.Info("start service")


        _timer.Interval = 60000
        AddHandler _timer.Elapsed, AddressOf Me.OnTimer
        _timer.Start()

    End Sub

    Protected Overrides Sub OnStop()
        ' サービスを停止するのに必要な終了処理を実行するコードをここに追加します。
        If _timer IsNot Nothing Then
            _timer.Stop()
            RemoveHandler _timer.Elapsed, AddressOf Me.OnTimer
            _timer.Dispose()
            _timer = Nothing
        End If

        log.Info("stop service")

    End Sub

    Private Sub OnTimer(sender As Object, e As Timers.ElapsedEventArgs)

        'Pooling Service
        log.Info("sevice is running!")

    End Sub

End Class
