import PlLaw.Ext

/-! DU/2002/985: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_985
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/297" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/512" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/1782" => .uchylony
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/886" => .uchylony
  | "DU/2017/1120" => .uchylony
  | "DU/2017/1369" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/570" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1954"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/985"⟩, ⟨1, "DU/2016/1954"⟩, ⟨6, "DU/2005/565"⟩, ⟨37, "DU/2013/628"⟩, ⟨38, "DU/2013/628"⟩, ⟨42, "DU/1990/179"⟩, ⟨43, "DU/2013/628"⟩, ⟨44, "DU/2013/628"⟩, ⟨53, "DU/2013/628"⟩, ⟨54, "DU/2013/628"⟩, ⟨85, "DU/2017/1370"⟩, ⟨85, "DU/2002/1270"⟩, ⟨105, "DU/1984/24"⟩, ⟨113, "DU/2002/1270"⟩, ⟨168, "DU/1989/178"⟩, ⟨168, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2016/886"⟩, ⟨6, "DU/2017/570"⟩, ⟨37, "DU/2017/1120"⟩, ⟨42, "DU/2016/1782"⟩, ⟨85, "DU/2017/1369"⟩, ⟨168, "DU/1983/297"⟩, ⟨168, "DU/1997/512"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_985
