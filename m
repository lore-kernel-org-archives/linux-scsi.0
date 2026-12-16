Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458220;
	b=rFnLQ4aJh8ul1Lpbou37lGv1Z3hfJiBubKnwxMrJigbJAnDjjC9X7Ej6VtyP/TemFLfq
	 wsIu2nrdRe4etOpFdNUR0qiNfHfO1O+RaiJyEwi9fVN2tTYLtn24UG29FvIXXV6GoB8iu
	 tJ2lVgzmO6/wB6dRqu/lwWtsZWWIZILxM4SeAq7OMBUcYne+wGzF24olJ1XfbCBdERwV2
	 zsKk4CIdL4A04rqTWxqYxt+r01sDleVC/k6R3JOLHwSZMMwzM+Jgv7XIZyycIOxjK5g/2
	 JTK4CI5L02wFY34vt/kMDmYnf8K3earj7+5haa86BSeTzfzKARBj2BDGnDZeB60fQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MwI8c1E5NEY1ucO/N/P49FUsu8eo8SMdZVpRpW5tr2I=;
	b=qFQY5UyEMZoMehBQuBXojp2IMu3ZYDrUnyjP/+ThnWrMIzCAcon6BXsZyo7wVFgmvaCf
	 w0mr52g2RilUfNIXK7Kxusm89SvlcM9Iu7PHYDw4f9Di4Kv3ypKlHvQqhjbM99gqg3kHc
	 J/lxx+D9gqOlHQOUjRHqlpSquQ/CyqvJ8YiUMF8M08MdLIXfpaEXjhB+OqTOgib7kfIOr
	 lYQas4s16rXgcNKHTpSxw4Ll88k0GwdTmywS2VtzFeY0Kqtw3/lh7eqCCccLh/Zc2fjcK
	 gmPQlCT7woNp1KAPd/XdThWX37HPuczYifskJqEi3tNXBw0+zTjgbAQ9hszHv7SKIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEgodJ6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652AF606A337;
	Wed, 16 Dec 2026 21:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEgodJ6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50971F01565;
	Wed, 16 Dec 2026 21:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458220;
	bh=MwI8c1E5NEY1ucO/N/P49FUsu8eo8SMdZVpRpW5tr2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEgodJ6kjCFw03gbuqM2JoUdaMMcob2f5giSxxE1C6qUoOwHB9Zv/z4rltl6Syeg3
	 lb+vq//VovfpFLzrUkKHhhPhSCgN2eGKV3WiazAjoa4AuXOfFJtYY+4yUwtoXlS6ak
	 IosC/V49G+leYK0IegjU3o69r1VTQsQq3G3iNdv4nRnWWEFlRIJAyT3zVDGgrrGihd
	 0ks6eUSGrLMLX+A14lnAfoWTQQbIi80mSKYAAJuSOs5+j16SaDXRMn4NjoUIeuO0Ok
	 qORwUtc+FC1X6L8uehq2D59xRRjOONVtfLkb9+8jjcFvI24bRszRkcMxWk9PilMDBy
	 mx9WboFYZP8sA==
Message-ID: <sashiko-outbox-274057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/20] PCI/TPH: Save TPH state in the saved config
 store
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, linux-pci@vger.kernel.org, linux-scsi@vger.kernel.org
Cc: "Alexander Graf" <graf@amazon.com>, "Alex Deucher" <alexander.deucher@amd.com>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "David
 Airlie" <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josh
 Hilke" <jrhilke@google.com>, "Kenneth Feng" <kenneth.feng@amd.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, =?utf-8?b?T2xpdmVyIE8nSGFsbG9yYW4=?= <oohall@gmail.com>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Samiullah
 Khawaja" <skhawaja@google.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Simona
 Vetter" <simona@ffwll.ch>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Vipin
 Sharma" <vipinsh@google.com>
In-Reply-To: <20261215215406.985352-14-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-14-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/TPH: unguarded live ST table size in
  pci_restore_tph_state()
- [Low] PCI/TPH: partial reservation of PCI_TPH_CTRL without ST table
--

commit df6640898a1d7fdb102ec4bedd75bba2bddc6818
Author: David Matlack <dmatlack@google.com>

PCI/TPH: Save TPH state in the saved config store

This commit converts TPH state save and restore to use the per-device
saved config store instead of a private pci_cap_saved_state buffer.

> diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
> index 4d064b86befcc..12b513b3a353a 100644
> --- a/drivers/pci/tph.c
> +++ b/drivers/pci/tph.c

[ ... ]

> @@ -452,29 +449,19 @@ void pci_restore_tph_state(struct pci_dev *pdev)
>  	if (!pdev->tph_enabled)
>  		return;
> =20
> -	save_state =3D pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
> -	if (!save_state)
> -		return;
> -
>  	/* Restore control register and all ST entries */
> -	cap =3D &save_state->cap.data[0];
> -	pci_write_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, *cap++);
> -	st_entry =3D (u16 *)cap;
> +	pci_saved_config_restore_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
>  	offset =3D PCI_TPH_BASE_SIZEOF;
>  	num_entries =3D pcie_tph_get_st_table_size(pdev);
>  	for (i =3D 0; i < num_entries; i++) {
> -		pci_write_config_word(pdev, pdev->tph_cap + offset,
> -				      *st_entry++);
> +		pci_saved_config_restore_word(pdev, pdev->tph_cap + offset);
>  		offset +=3D sizeof(u16);
>  	}
>  }

[Severity: Medium]
Can pci_restore_tph_state() walk past the reserved ST table if
pcie_tph_get_st_table_size() returns a larger count than was reserved at
init time?

pcie_tph_get_st_table_size() reads PCI_TPH_CAP twice, first in
pcie_tph_get_st_table_loc() and again for the table size.  If the device
disconnects or errors between the two reads, the second read returns
0xffffffff and the helper returns 2048 entries with cfg->incomplete false.

That triggers WARN_ONCE(!cfg->incomplete) in pci_saved_config_lookup()
on the first unreserved offset, and because the loop continues, it
writes saved 16-bit values to reserved registers of any subsequent
extended capabilities.

pci_save_tph_state() has the same issue in this commit, though it is
removed later in the series by commit "PCI: Save reserved capability
registers in a single pass".

Breaking out of the loop when !pci_saved_config_reserved(pdev,
pdev->tph_cap + offset), and reading PCI_TPH_CAP once in
pcie_tph_get_st_table_size(), would prevent both the warning and
crossing into neighboring capabilities.

[ ... ]

> @@ -508,16 +488,25 @@ void pci_no_tph(void)
>  	pr_info("PCIe TPH is disabled\n");
>  }
> =20
> -void pci_tph_init(struct pci_dev *pdev)
> +static void pci_reserve_tph_state(struct pci_dev *pdev)
>  {
>  	int num_entries;
> -	u32 save_size;
> =20
> +	pci_saved_config_reserve(pdev, pdev->tph_cap + PCI_TPH_CTRL,
> +				 sizeof(u32));
> +
> +	num_entries =3D pcie_tph_get_st_table_size(pdev);
> +	if (num_entries)
> +		pci_saved_config_reserve(pdev,
> +					 pdev->tph_cap + PCI_TPH_BASE_SIZEOF,
> +					 num_entries * sizeof(u16));
> +}

[Severity: Low]
Can splitting this into two pci_saved_config_reserve() calls leave
PCI_TPH_CTRL reserved when the ST table fails to reserve?

If a malformed device reports an ST table extending past dev->cfg_size,
the first call reserves PCI_TPH_CTRL while the second fails and sets
cfg->incomplete.  After reset or D3cold, pci_restore_tph_state() then
re-enables TPH with all ST table entries silently left at reset zeroes.

Since PCI_TPH_CTRL and PCI_TPH_BASE_SIZEOF are contiguous, a single
pci_saved_config_reserve() covering sizeof(u32) + num_entries *
sizeof(u16) would keep the reservation all-or-nothing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D13
