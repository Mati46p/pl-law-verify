import PlLaw.Ext

/-! DU/2001/86: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_86
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/173" => .uchylony
  | "DU/1958/40" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1976/122" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2017/194" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/2140" => .uchylony
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/346" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/638" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2020/568"⟩, ⟨0, "DU/2020/875"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/86"⟩, ⟨1, "DU/2019/1495"⟩, ⟨1, "DU/2020/568"⟩, ⟨1, "DU/2020/875"⟩, ⟨94, "DU/2020/875"⟩, ⟨94, "DU/2020/1087"⟩, ⟨94, "DU/2001/1371"⟩, ⟨178, "DU/2020/568"⟩, ⟨178, "DU/2020/695"⟩, ⟨178, "DU/2005/565"⟩, ⟨187, "DU/2020/695"⟩, ⟨187, "DU/1960/168"⟩, ⟨188, "DU/1960/168"⟩, ⟨194, "DU/1997/724"⟩, ⟨199, "DU/2005/565"⟩, ⟨201, "DU/1960/168"⟩, ⟨202, "DU/1960/168"⟩, ⟨212, "DU/1997/724"⟩, ⟨222, "DU/2005/565"⟩, ⟨224, "DU/1960/168"⟩, ⟨225, "DU/1960/168"⟩, ⟨233, "DU/1997/724"⟩, ⟨241, "DU/2005/565"⟩, ⟨243, "DU/1960/168"⟩, ⟨244, "DU/1960/168"⟩, ⟨259, "DU/1997/724"⟩, ⟨267, "DU/2005/565"⟩, ⟨269, "DU/1960/168"⟩, ⟨270, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/194"⟩, ⟨94, "DU/2019/2140"⟩, ⟨178, "DU/2020/346"⟩, ⟨187, "DU/2020/256"⟩, ⟨194, "DU/2020/638"⟩, ⟨317, "DU/1950/173"⟩, ⟨317, "DU/1958/40"⟩, ⟨317, "DU/1976/122"⟩, ⟨317, "DU/1992/341"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_86
