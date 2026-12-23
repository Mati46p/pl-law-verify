import PlLaw.Ext

/-! DU/2004/622: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_622
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/2005/565"⟩, ⟨42, "DU/1997/926"⟩, ⟨133, "DU/1964/296"⟩, ⟨138, "DU/2017/1086"⟩, ⟨148, "DU/1966/151"⟩, ⟨184, "DU/1997/602"⟩, ⟨210, "DU/1997/939"⟩, ⟨210, "DU/2015/1844"⟩, ⟨240, "DU/2012/1529"⟩, ⟨242, "DU/2011/1175"⟩, ⟨245, "DU/2011/1175"⟩, ⟨259, "DU/1997/926"⟩, ⟨285, "DU/1997/926"⟩, ⟨300, "DU/1997/926"⟩, ⟨309, "DU/1997/926"⟩, ⟨345, "DU/1997/926"⟩, ⟨348, "DU/1997/926"⟩, ⟨349, "DU/1997/926"⟩, ⟨350, "DU/1997/926"⟩, ⟨353, "DU/1997/926"⟩, ⟨364, "DU/2016/1947"⟩, ⟨365, "DU/1997/926"⟩, ⟨383, "DU/2016/65"⟩, ⟨424, "DU/2018/1668"⟩, ⟨468, "DU/1997/926"⟩, ⟨510, "DU/1997/926"⟩, ⟨511, "DU/2004/623"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1997/117"⟩, ⟨10, "DU/1997/117"⟩, ⟨11, "DU/1997/117"⟩, ⟨14, "DU/1997/117"⟩, ⟨22, "DU/1997/117"⟩, ⟨27, "DU/1997/117"⟩, ⟨30, "DU/1997/117"⟩, ⟨48, "DU/1997/117"⟩, ⟨55, "DU/1997/117"⟩, ⟨65, "DU/1997/117"⟩, ⟨115, "DU/1997/117"⟩, ⟨123, "DU/1997/117"⟩, ⟨132, "DU/1997/117"⟩, ⟨139, "DU/1997/117"⟩, ⟨145, "DU/1997/117"⟩, ⟨157, "DU/1997/117"⟩, ⟨165, "DU/1997/117"⟩, ⟨171, "DU/1997/117"⟩, ⟨196, "DU/1997/117"⟩, ⟨228, "DU/1997/117"⟩, ⟨234, "DU/1997/117"⟩, ⟨237, "DU/1997/117"⟩, ⟨254, "DU/1997/117"⟩, ⟨255, "DU/1997/117"⟩, ⟨256, "DU/1997/117"⟩, ⟨277, "DU/1997/117"⟩, ⟨279, "DU/1997/117"⟩, ⟨285, "DU/1997/117"⟩, ⟨300, "DU/1997/117"⟩, ⟨301, "DU/1997/117"⟩, ⟨332, "DU/1997/117"⟩, ⟨497, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_622
