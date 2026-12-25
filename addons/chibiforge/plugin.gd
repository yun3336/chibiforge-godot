@tool
extends EditorPlugin
## ChibiForge Runtime (MIT)
## 啟用外掛後，可直接將 res://addons/chibiforge/chibi_runtime.gd 掛載至角色根節點（Node2D），
## 並搭配從 ChibiForge 匯出的 res://chibi/ 資料夾使用；此處不註冊全域 class_name 以避免與匯出包內副本衝突。


func _enter_tree() -> void:
	pass


func _exit_tree() -> void:
	pass
