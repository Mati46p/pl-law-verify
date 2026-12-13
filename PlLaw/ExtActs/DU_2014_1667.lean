import PlLaw.Ext

/-! DU/2014/1667: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1667
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/836" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/194" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/1112" => .uchylony
  | "DU/2013/1030" => .uchylony
  | "DU/2013/217" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1161" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/769"⟩, ⟨17, "DU/2011/654"⟩, ⟨53, "DU/2014/265"⟩, ⟨53, "DU/2014/1161"⟩, ⟨53, "DU/2000/1037"⟩, ⟨119, "DU/2000/1037"⟩, ⟨188, "DU/2003/535"⟩, ⟨1512, "DU/1964/296"⟩, ⟨1512, "DU/2003/535"⟩, ⟨1639, "DU/1989/194"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2013/217"⟩, ⟨53, "DU/2013/1030"⟩, ⟨188, "DU/2012/1112"⟩, ⟨220, "DU/1934/836"⟩, ⟨1512, "DU/2014/101"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1667
