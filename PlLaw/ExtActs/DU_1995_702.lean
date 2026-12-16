import PlLaw.Ext

/-! DU/1995/702: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_702
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2004/535"⟩, ⟨12, "DU/2004/535"⟩, ⟨14, "DU/2018/646"⟩, ⟨15, "DU/2018/646"⟩, ⟨32, "DU/2004/535"⟩, ⟨34, "DU/2004/535"⟩, ⟨39, "DU/2004/535"⟩, ⟨40, "DU/1997/926"⟩, ⟨42, "DU/1995/439"⟩, ⟨42, "DU/1998/887"⟩, ⟨50, "DU/2004/535"⟩, ⟨86, "DU/1997/926"⟩, ⟨87, "DU/1997/926"⟩, ⟨90, "DU/2018/1629"⟩, ⟨94, "DU/2018/646"⟩, ⟨107, "DU/1997/926"⟩, ⟨134, "DU/1991/350"⟩, ⟨141, "DU/2000/1037"⟩, ⟨143, "DU/2018/1629"⟩, ⟨155, "DU/2005/565"⟩, ⟨166, "DU/1995/439"⟩, ⟨167, "DU/1995/439"⟩, ⟨168, "DU/1998/887"⟩, ⟨170, "DU/2010/1427"⟩, ⟨172, "DU/2002/1204"⟩, ⟨172, "DU/2005/565"⟩, ⟨189, "DU/2018/771"⟩, ⟨198, "DU/1997/926"⟩, ⟨199, "DU/2006/1119"⟩, ⟨200, "DU/2023/1234"⟩, ⟨202, "DU/1995/439"⟩, ⟨208, "DU/1997/926"⟩, ⟨234, "DU/2025/769"⟩, ⟨242, "DU/2025/820"⟩, ⟨246, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨245, "DU/1993/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_702
