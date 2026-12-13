import PlLaw.Ext

/-! DU/2017/1543: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1543
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/982" => .uchylony
  | "DU/2014/1175" => .obowiazujacy
  | "DU/2014/1682" => .obowiazujacy
  | "DU/2016/1518" => .uchylony
  | "DU/2016/1713" => .uchylony
  | "DU/2016/1827" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/1990" => .uchylony
  | "DU/2016/2066" => .obowiazujacy
  | "DU/2016/963" => .uchylony
  | "DU/2017/1065" => .uchylony
  | "DU/2017/1292" => .obowiazujacy
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/858" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | "DU/2017/966" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1292"⟩, ⟨0, "DU/2017/1321"⟩, ⟨0, "DU/2017/1428"⟩, ⟨69, "DU/1998/887"⟩, ⟨70, "DU/2016/1948"⟩, ⟨70, "DU/2017/708"⟩, ⟨70, "DU/2017/962"⟩, ⟨70, "DU/2017/966"⟩, ⟨70, "DU/2017/1477"⟩, ⟨70, "DU/2001/1148"⟩, ⟨71, "DU/2013/1650"⟩, ⟨71, "DU/2014/1175"⟩, ⟨71, "DU/2014/1682"⟩, ⟨71, "DU/2003/1268"⟩, ⟨72, "DU/2003/2255"⟩, ⟨73, "DU/2017/624"⟩, ⟨73, "DU/2017/1273"⟩, ⟨73, "DU/2017/1529"⟩, ⟨73, "DU/2006/1635"⟩, ⟨76, "DU/2016/1948"⟩, ⟨76, "DU/2016/2066"⟩, ⟨76, "DU/2017/60"⟩, ⟨76, "DU/2017/858"⟩, ⟨76, "DU/2013/1650"⟩, ⟨108, "DU/2016/195"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1065"⟩, ⟨0, "DU/2004/1001"⟩, ⟨69, "DU/2016/963"⟩, ⟨70, "DU/2016/1713"⟩, ⟨71, "DU/2013/982"⟩, ⟨72, "DU/2016/1518"⟩, ⟨73, "DU/2016/1827"⟩, ⟨76, "DU/2016/1990"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1543
