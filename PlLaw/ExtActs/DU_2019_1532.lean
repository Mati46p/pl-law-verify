import PlLaw.Ext

/-! DU/2019/1532: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1532
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2022/2088" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1223"⟩, ⟨3, "DU/2001/627"⟩, ⟨9, "DU/1960/168"⟩, ⟨11, "DU/1964/296"⟩, ⟨23, "DU/2015/1223"⟩, ⟨36, "DU/2009/1070"⟩, ⟨36, "DU/2015/1223"⟩, ⟨50, "DU/1994/591"⟩, ⟨51, "DU/1994/591"⟩, ⟨52, "DU/1994/591"⟩, ⟨53, "DU/1994/591"⟩, ⟨101, "DU/1960/168"⟩, ⟨109, "DU/2004/1291"⟩, ⟨124, "DU/2016/831"⟩, ⟨124, "DU/2015/1223"⟩, ⟨126, "DU/2016/831"⟩, ⟨127, "DU/2015/1223"⟩, ⟨128, "DU/2015/1223"⟩, ⟨130, "DU/2016/831"⟩, ⟨131, "DU/2015/1223"⟩, ⟨132, "DU/2015/478"⟩, ⟨133, "DU/2015/478"⟩, ⟨141, "DU/1997/553"⟩, ⟨141, "DU/2019/1532"⟩, ⟨142, "DU/2016/831"⟩, ⟨153, "DU/1966/151"⟩, ⟨188, "DU/2015/1223"⟩, ⟨189, "DU/2009/1240"⟩, ⟨191, "DU/2022/2687"⟩, ⟨193, "DU/2022/2088"⟩, ⟨195, "DU/2022/2088"⟩, ⟨200, "DU/2022/2088"⟩, ⟨202, "DU/2022/2687"⟩, ⟨203, "DU/2022/2687"⟩, ⟨205, "DU/2009/1240"⟩, ⟨206, "DU/2009/1240"⟩, ⟨223, "DU/1966/151"⟩, ⟨235, "DU/2007/905"⟩, ⟨256, "DU/1966/151"⟩, ⟨257, "DU/1960/168"⟩, ⟨258, "DU/2019/1532"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1532
