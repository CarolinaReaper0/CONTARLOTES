;--------------------------------------------------------
; CONTARLOTES
; Version: 1.0.0
; Author: @CarolinaReaper0
;
; Comando: CONTARLOTES
; Contabiliza automaticamente a quantidade de lotes contidos dentro de cada bacia e insere o resultado diretamente no desenho.
;
; Licença: MIT
; https://github.com/CarolinaReaper0/CONTARLOTES
;--------------------------------------------------------
(vl-load-com)

(defun get-centroid (ent)
  ;; Calcula o centróide como média dos vértices
  (setq pts '())
  (setq data (entget ent))
  (foreach d data
    (if (= (car d) 10) ;; código de grupo 10 = ponto de vértice
      (setq pts (cons (cdr d) pts))))
  (if pts
    (list (/ (apply '+ (mapcar 'car pts)) (length pts))
          (/ (apply '+ (mapcar 'cadr pts)) (length pts)))
  )
)

(defun point-in-poly (pt polyEnt)
  ;; Algoritmo ray-casting
  (setq polyPts '())
  (setq data (entget polyEnt))
  (foreach d data
    (if (= (car d) 10)
      (setq polyPts (append polyPts (list (cdr d))))))
  (setq inside nil)
  (setq j (1- (length polyPts)))
  (repeat (length polyPts)
    (setq pi (nth j polyPts))
    (setq j (rem (1+ j) (length polyPts)))
    (setq pj (nth j polyPts))
    (if (and
          (<= (cadr pt) (max (cadr pi) (cadr pj)))
          (>  (cadr pt) (min (cadr pi) (cadr pj)))
          (<  (car pt)
              (+ (car pi)
                 (* (- (car pj) (car pi))
                    (/ (- (cadr pt) (cadr pi))
                       (- (cadr pj) (cadr pi)))))))
      (setq inside (not inside)))
  )
  inside
)

(defun c:CONTARLOTES ()
  (prompt "\nContando lotes dentro de todas as bacias na layer 'Divisão-bacia'...")
  ;; Seleciona todas as bacias
  (setq basinsSS (ssget "X" '((8 . "Divisão-bacia"))))
  ;; Seleciona todos os lotes
  (setq lotsSS (ssget "X" '((8 . "Drw-Lote"))))
  (if (and basinsSS lotsSS)
    (progn
      (setq b 0)
      (while (< b (sslength basinsSS))
        (setq basin (ssname basinsSS b))
        (setq count 0 i 0)
        ;; Loop pelos lotes
        (while (< i (sslength lotsSS))
          (setq lot (ssname lotsSS i))
          (setq centroid (get-centroid lot))
          (if (and centroid (point-in-poly centroid basin))
            (setq count (1+ count)))
          (setq i (1+ i)))
        ;; Escreve texto no centróide da bacia
        (setq basinCentroid (get-centroid basin))
        (if basinCentroid
          (command "TEXT" "J" "MC" basinCentroid 5.0 0 (strcat "Lotes: " (itoa count))))
        (prompt (strcat "\nBacia " (itoa (1+ b)) ": " (itoa count) " lotes dentro."))
        (setq b (1+ b)))
    )
    (prompt "\nNenhuma bacia ou lote encontrado."))
  (princ))

(prompt "\nCONTARLOTES carregado com sucesso. Execute com o comando CONTARLOTES.")
(princ)
