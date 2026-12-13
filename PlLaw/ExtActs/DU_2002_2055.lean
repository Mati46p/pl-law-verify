import PlLaw.Ext

/-! DU/2002/2055: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2055
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1991/149" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/143" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/298" => .uchylony
  | "DU/1997/509" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/228" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/294" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/632" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/26" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/637" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1689" => .obowiazujacy
  | "DU/2002/1730" => .obowiazujacy
  | "DU/2002/1923" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/368" => .uchylony
  | "DU/2002/447" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/820" => .uchylony
  | "DU/2002/981" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/775"⟩, ⟨0, "DU/1997/673"⟩, ⟨0, "DU/1997/741"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/2002/253"⟩, ⟨19, "DU/1996/561"⟩, ⟨56, "DU/1981/122"⟩, ⟨59, "DU/1991/149"⟩, ⟨59, "DU/1993/159"⟩, ⟨59, "DU/1995/143"⟩, ⟨59, "DU/1998/604"⟩, ⟨60, "DU/1994/385"⟩, ⟨60, "DU/1997/164"⟩, ⟨60, "DU/1997/691"⟩, ⟨60, "DU/2001/637"⟩, ⟨65, "DU/1996/496"⟩, ⟨65, "DU/1997/554"⟩, ⟨65, "DU/1997/726"⟩, ⟨65, "DU/1998/668"⟩, ⟨65, "DU/2000/1268"⟩, ⟨65, "DU/2001/1190"⟩, ⟨65, "DU/2001/1800"⟩, ⟨65, "DU/2002/1007"⟩, ⟨65, "DU/2002/1271"⟩, ⟨65, "DU/2002/1360"⟩, ⟨74, "DU/1994/600"⟩, ⟨74, "DU/1996/496"⟩, ⟨74, "DU/1997/770"⟩, ⟨74, "DU/1998/668"⟩, ⟨74, "DU/2000/1228"⟩, ⟨75, "DU/2002/676"⟩, ⟨75, "DU/1995/433"⟩, ⟨93, "DU/1996/775"⟩, ⟨93, "DU/1997/770"⟩, ⟨93, "DU/2000/1041"⟩, ⟨93, "DU/2001/1800"⟩, ⟨102, "DU/2000/948"⟩, ⟨102, "DU/2001/1086"⟩, ⟨102, "DU/2001/1802"⟩, ⟨102, "DU/2002/1730"⟩, ⟨105, "DU/2002/253"⟩, ⟨105, "DU/2002/1689"⟩, ⟨105, "DU/2002/1923"⟩, ⟨113, "DU/2000/294"⟩, ⟨113, "DU/1997/164"⟩, ⟨117, "DU/1998/872"⟩, ⟨117, "DU/1998/1126"⟩, ⟨117, "DU/2000/70"⟩, ⟨117, "DU/2000/136"⟩, ⟨117, "DU/2000/228"⟩, ⟨117, "DU/2000/239"⟩, ⟨117, "DU/2000/632"⟩, ⟨117, "DU/2000/1041"⟩, ⟨117, "DU/2000/1312"⟩, ⟨117, "DU/2001/497"⟩, ⟨117, "DU/2001/1084"⟩, ⟨117, "DU/2001/1194"⟩, ⟨117, "DU/2001/1623"⟩, ⟨117, "DU/1964/93"⟩, ⟨122, "DU/1981/122"⟩, ⟨122, "DU/1995/433"⟩, ⟨122, "DU/2002/253"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/493"⟩, ⟨0, "DU/1998/1014"⟩, ⟨0, "DU/2000/550"⟩, ⟨0, "DU/2001/26"⟩, ⟨19, "DU/2002/1397"⟩, ⟨56, "DU/2002/981"⟩, ⟨60, "DU/1993/202"⟩, ⟨60, "DU/1997/298"⟩, ⟨60, "DU/2000/1319"⟩, ⟨65, "DU/1994/96"⟩, ⟨65, "DU/1997/885"⟩, ⟨65, "DU/2000/1157"⟩, ⟨65, "DU/2001/1229"⟩, ⟨65, "DU/2002/984"⟩, ⟨74, "DU/2002/984"⟩, ⟨75, "DU/2002/368"⟩, ⟨75, "DU/2002/984"⟩, ⟨93, "DU/1996/405"⟩, ⟨93, "DU/1997/509"⟩, ⟨93, "DU/2000/550"⟩, ⟨101, "DU/2002/447"⟩, ⟨101, "DU/1997/754"⟩, ⟨105, "DU/2002/820"⟩, ⟨122, "DU/1993/202"⟩, ⟨122, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2055
