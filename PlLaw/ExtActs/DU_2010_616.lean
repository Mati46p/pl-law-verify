import PlLaw.Ext

/-! DU/2010/616: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_616
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2009/1240"⟩, ⟨2, "DU/2018/1668"⟩, ⟨37, "DU/2006/1592"⟩, ⟨51, "DU/1974/141"⟩, ⟨52, "DU/2008/1505"⟩, ⟨114, "DU/2018/1668"⟩, ⟨135, "DU/1974/141"⟩, ⟨169, "DU/2018/1668"⟩, ⟨182, "DU/1974/141"⟩, ⟨195, "DU/1964/93"⟩, ⟨208, "DU/1964/93"⟩, ⟨214, "DU/2018/1668"⟩, ⟨215, "DU/2018/1668"⟩, ⟨222, "DU/2018/1668"⟩, ⟨227, "DU/2018/1668"⟩, ⟨233, "DU/2018/1668"⟩, ⟨235, "DU/2003/873"⟩, ⟨236, "DU/2014/1146"⟩, ⟨236, "DU/2022/1079"⟩, ⟨237, "DU/2014/1146"⟩, ⟨246, "DU/2004/1546"⟩, ⟨249, "DU/2022/1079"⟩, ⟨250, "DU/2022/1079"⟩, ⟨258, "DU/1994/83"⟩, ⟨261, "DU/2018/1668"⟩, ⟨262, "DU/2010/619"⟩, ⟨298, "DU/2018/1668"⟩, ⟨302, "DU/2010/618"⟩, ⟨303, "DU/2010/619"⟩, ⟨306, "DU/2008/730"⟩, ⟨334, "DU/2018/1668"⟩, ⟨344, "DU/1960/168"⟩, ⟨375, "DU/2003/535"⟩, ⟨412, "DU/2009/1240"⟩, ⟨414, "DU/2009/1240"⟩, ⟨418, "DU/2009/1240"⟩, ⟨431, "DU/2019/2019"⟩, ⟨432, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_616
