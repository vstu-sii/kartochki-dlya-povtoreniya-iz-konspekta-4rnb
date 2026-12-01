# README PR рецензируемой команде

Отправлен 01.12.2026: https://github.com/vstu-sii/razbor-obrascheniy-v-podderzhku-rh5e/pull/24

Base: main. Head: ermakovamarona10102005-art:lab7-readme-navigation, SHA e5942a0. Изменён только README: разделены LAB02-заглушки, полный Delivery runtime и Quality replay; приведены точные теги и команды checkout. PR отправлен, его принятие зависит от команды.

Оба контейнерных запуска на чистых GitHub Actions runners прошли: https://github.com/vstu-sii/kartochki-dlya-povtoreniya-iz-konspekta-4rnb/actions/runs/46700759086 . Jobs peer-readme и peer-delivery-release, артефакты lab7-peer-readme и lab7-peer-delivery-release. UI и health — 200. Это offline/заглушки и extractive baseline, live-модели не измерялись.

README-fix.patch и README.peer.proposed.md соответствуют отправленному diff. Для другого base проверяйте git apply --check.
