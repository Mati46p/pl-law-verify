import PlLaw.Ext

/-! DU/2005/565: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_565
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/577" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1396" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/219" => .uchylony
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/285" => .obowiazujacy
  | "DU/2004/463" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/896" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/2" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2002/676"⟩, ⟨23, "DU/2002/1204"⟩, ⟨23, "DU/2004/959"⟩, ⟨24, "DU/2002/1204"⟩, ⟨34, "DU/2002/1271"⟩, ⟨34, "DU/2004/285"⟩, ⟨230, "DU/1992/428"⟩, ⟨306, "DU/1960/168"⟩, ⟨310, "DU/1960/168"⟩, ⟨318, "DU/1983/173"⟩, ⟨326, "DU/1992/428"⟩, ⟨327, "DU/1997/24"⟩, ⟨327, "DU/1998/668"⟩, ⟨327, "DU/2003/1568"⟩, ⟨328, "DU/1998/887"⟩, ⟨341, "DU/2000/718"⟩, ⟨354, "DU/2001/761"⟩, ⟨354, "DU/2004/959"⟩, ⟨355, "DU/2001/1198"⟩, ⟨355, "DU/2002/1271"⟩, ⟨355, "DU/2004/2407"⟩, ⟨359, "DU/2002/1068"⟩, ⟨359, "DU/2004/959"⟩, ⟨360, "DU/2002/1360"⟩, ⟨361, "DU/2003/2255"⟩, ⟨369, "DU/2004/593"⟩, ⟨369, "DU/2004/2703"⟩, ⟨374, "DU/2004/2703"⟩, ⟨392, "DU/1997/939"⟩, ⟨393, "DU/1997/938"⟩, ⟨394, "DU/2004/870"⟩, ⟨394, "DU/2004/959"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2004/1808"⟩, ⟨34, "DU/2002/926"⟩, ⟨34, "DU/2004/219"⟩, ⟨34, "DU/1997/883"⟩, ⟨35, "DU/1999/95"⟩, ⟨60, "DU/2003/148"⟩, ⟨60, "DU/1998/1014"⟩, ⟨63, "DU/1998/1014"⟩, ⟨230, "DU/2001/577"⟩, ⟨310, "DU/2000/1071"⟩, ⟨318, "DU/2002/1396"⟩, ⟨326, "DU/2001/577"⟩, ⟨327, "DU/2002/984"⟩, ⟨340, "DU/2003/148"⟩, ⟨340, "DU/1998/1014"⟩, ⟨356, "DU/2001/1450"⟩, ⟨360, "DU/2004/2087"⟩, ⟨364, "DU/2004/463"⟩, ⟨369, "DU/2004/1001"⟩, ⟨373, "DU/2004/896"⟩, ⟨374, "DU/2004/1001"⟩, ⟨392, "DU/2002/665"⟩, ⟨393, "DU/2005/2"⟩, ⟨394, "DU/2002/1385"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_565
