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
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2022/2088" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2025/759" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1223"⟩, ⟨3, "DU/2001/627"⟩, ⟨9, "DU/1960/168"⟩, ⟨11, "DU/1964/296"⟩, ⟨23, "DU/2015/1223"⟩, ⟨36, "DU/2009/1070"⟩, ⟨36, "DU/2015/1223"⟩, ⟨50, "DU/1994/591"⟩, ⟨51, "DU/1994/591"⟩, ⟨52, "DU/1994/591"⟩, ⟨53, "DU/1994/591"⟩, ⟨93, "DU/1997/553"⟩, ⟨93, "DU/2019/1532"⟩, ⟨97, "DU/1960/168"⟩, ⟨105, "DU/2004/1291"⟩, ⟨115, "DU/2016/831"⟩, ⟨115, "DU/2015/1223"⟩, ⟨117, "DU/2016/831"⟩, ⟨118, "DU/2015/1223"⟩, ⟨119, "DU/2015/1223"⟩, ⟨121, "DU/2016/831"⟩, ⟨122, "DU/2015/1223"⟩, ⟨123, "DU/2015/478"⟩, ⟨124, "DU/2015/478"⟩, ⟨132, "DU/1997/553"⟩, ⟨132, "DU/2019/1532"⟩, ⟨132, "DU/2016/831"⟩, ⟨147, "DU/1966/151"⟩, ⟨181, "DU/2015/1223"⟩, ⟨182, "DU/2009/1240"⟩, ⟨186, "DU/2022/2088"⟩, ⟨188, "DU/2022/2088"⟩, ⟨192, "DU/2022/2088"⟩, ⟨194, "DU/2022/2687"⟩, ⟨195, "DU/2022/2687"⟩, ⟨197, "DU/2009/1240"⟩, ⟨198, "DU/2009/1240"⟩, ⟨211, "DU/1966/151"⟩, ⟨223, "DU/2007/905"⟩, ⟨245, "DU/1966/151"⟩, ⟨247, "DU/1960/168"⟩, ⟨249, "DU/2019/1532"⟩, ⟨357, "DU/2019/1532"⟩, ⟨360, "DU/2025/759"⟩, ⟨381, "DU/2018/2538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1532
