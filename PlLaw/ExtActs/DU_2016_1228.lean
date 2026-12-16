import PlLaw.Ext

/-! DU/2016/1228: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1228
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/963" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/546" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/679" => .uchylony
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/622"⟩, ⟨128, "DU/1966/151"⟩, ⟨133, "DU/1989/195"⟩, ⟨134, "DU/1997/926"⟩, ⟨140, "DU/1999/930"⟩, ⟨145, "DU/2000/959"⟩, ⟨146, "DU/2000/1250"⟩, ⟨152, "DU/2000/1321"⟩, ⟨153, "DU/2002/1360"⟩, ⟨191, "DU/2004/535"⟩, ⟨224, "DU/2004/963"⟩, ⟨233, "DU/2006/546"⟩, ⟨239, "DU/2006/1045"⟩, ⟨240, "DU/2006/1225"⟩, ⟨243, "DU/2009/11"⟩, ⟨302, "DU/2011/1175"⟩, ⟨303, "DU/2016/542"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨158, "DU/2003/1590"⟩, ⟨183, "DU/2003/2275"⟩, ⟨186, "DU/2004/94"⟩, ⟨232, "DU/2004/1807"⟩, ⟨274, "DU/2009/1323"⟩, ⟨299, "DU/2010/679"⟩, ⟨305, "DU/1997/117"⟩, ⟨306, "DU/1997/117"⟩, ⟨309, "DU/1997/117"⟩, ⟨310, "DU/1997/117"⟩, ⟨315, "DU/1997/117"⟩, ⟨319, "DU/1997/117"⟩, ⟨320, "DU/1997/117"⟩, ⟨323, "DU/1997/117"⟩, ⟨324, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1228
