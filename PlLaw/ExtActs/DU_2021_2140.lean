import PlLaw.Ext

/-! DU/2021/2140: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2140
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/823" => .obowiazujacy
  | "DU/2021/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1538"⟩, ⟨260, "DU/1997/939"⟩, ⟨274, "DU/1997/940"⟩, ⟨275, "DU/2000/1252"⟩, ⟨276, "DU/2003/535"⟩, ⟨277, "DU/2003/594"⟩, ⟨283, "DU/2004/1546"⟩, ⟨286, "DU/2005/1537"⟩, ⟨310, "DU/2005/1539"⟩, ⟨311, "DU/2006/1119"⟩, ⟨314, "DU/2012/855"⟩, ⟨317, "DU/2010/226"⟩, ⟨328, "DU/2011/1175"⟩, ⟨329, "DU/2015/238"⟩, ⟨331, "DU/2015/978"⟩, ⟨338, "DU/2015/1513"⟩, ⟨344, "DU/2005/1538"⟩, ⟨345, "DU/2005/1538"⟩, ⟨348, "DU/2005/1538"⟩, ⟨349, "DU/2005/1538"⟩, ⟨352, "DU/2005/1538"⟩, ⟨353, "DU/2005/1538"⟩, ⟨355, "DU/2005/1538"⟩, ⟨356, "DU/2005/1538"⟩, ⟨358, "DU/2005/1538"⟩, ⟨360, "DU/2005/1538"⟩, ⟨361, "DU/2005/1538"⟩, ⟨362, "DU/2005/1538"⟩, ⟨363, "DU/2015/1844"⟩, ⟨364, "DU/2016/996"⟩, ⟨411, "DU/2017/2486"⟩, ⟨412, "DU/2018/649"⟩, ⟨413, "DU/2018/1130"⟩, ⟨418, "DU/2019/823"⟩, ⟨419, "DU/2021/680"⟩, ⟨427, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2140
