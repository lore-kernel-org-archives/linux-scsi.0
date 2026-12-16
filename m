Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458215;
	b=FRcfDc7ZT0U/WSBxRXkW4+3JBbb47bOzcoYtWB7FFejC9knaTQdTQNkMGwz3Dl+W9jzw
	 XyAI1ZOqzJtfOf5IZCvbZJmzN/CMda6QFKXqDMRnFAQ1mTAHzkw0t5Feo9BYaiOIq3XGV
	 /58jNmle/uxLS9/BS61j5Udtg3Tmvnu6981yM8qG7MiZVzavhIcb3e6NQJOWS+yLOGUSd
	 wqyrP7cE+unx1lS4ApH+3nx9onznn8bAg2aEFNjE0F3+FVPTfizC+d/hokGmFVTkS1ePr
	 fi+yIIAHnb3KtmAc5GIk+jjzgNqSjz6QZ7rKnqgN5IPdC5KLJxXg2kx6vgpJG81VNKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lSv2kNvuCn/CmOHdytvLYkzkVAP7lsfJOcONt5cl5ek=;
	b=0i6t8Xx+K+Y8d1RWK+txK5R7Hw1WdjvK3DgS/nXNvobOvhGNsj6upHS6SOTb6p7tkUAj
	 jbfk3sqUEXg4b4CYSgNd1mIeKzkrpNtvVhfaR0TYm3L6dJTGo5gsWYsdRjWgAdq6pgzIy
	 JW7I3oNAEgDP6LT8WvR90kW/o2X+0Ky14WtpCR7nNLCxAdX7zQocZ7is+uejSJsTZcZwc
	 //DNndtuMl0d0h0nz0FLcudbohF9h/W4BRRnnOoIkkBJ6OW6JuGk3cDlqFOEWgVkQk4cz
	 tAV9whKzzW0vQRCoev5as/ruj6ZctPa8SQdt/AhWmNlPM/SOi5Co4AcokxsPYIiM9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnwDgd4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664C2606A33A;
	Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnwDgd4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135E61F00936;
	Wed, 16 Dec 2026 21:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458215;
	bh=lSv2kNvuCn/CmOHdytvLYkzkVAP7lsfJOcONt5cl5ek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hnwDgd4CM/40j8X+WrrNY4xxsZ120+iOOjrPo4wx9bQF/OZzm0Ysr0BECQONw9TdO
	 KDGjuPh3CdwnZ2J5acWV8GAiK5L5nb+Tv97qTzdVMkxef3rnoRIKpuINGcrubk7rws
	 21G59qJWjeGAldJXo/n5fCzA6JhK1jBYmI2PgVS9MgK4z12NixDQlb8R/iBvcntAmk
	 dj3c4TfFqzvyT+gWAkXJMqpVFqHOWNvDBlpU7dhTtpiPHfmflrecYRMKbMYkOj2PNA
	 p1CVAPwGZtZXkhEcuqr/N1JSMv7Irv+nfSF78cmnvGdlsg8aLnIg3Ntqcgjw0aEzEg
	 qm2OP5GWnFW8w==
Message-ID: <sashiko-outbox-274053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config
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
In-Reply-To: <20261215215406.985352-10-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-10-dmatlack@google.com>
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
Date: Wed, 16 Dec 2026 21:56:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/ASPM: unguarded device-supplied LTR offset in
  pci_restore_ltr_state() can WARN
--

commit c1868b9b9c98fa6ed372828c4c0bb019a207d4be
Author: David Matlack <dmatlack@google.com>

PCI/ASPM: Save LTR state in the saved config store

This commit migrates LTR capability state saving and restoring from a priva=
te
pci_cap_saved_state buffer to the per-device saved config store, reserving =
the
latency registers by config space offset during device setup.

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index ba096fb4d5a63..02185642b1fc7 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c

[ ... ]

> @@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
>  	if (!ltr)
>  		return;
> =20
> -	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
> -	if (!save_state) {
> -		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after re=
sume\n");
> +	/* Some broken devices only support dword access to LTR */
> +	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
> +}
> +
> +void pci_reserve_ltr_state(struct pci_dev *dev)
> +{
> +	int ltr;
> +
> +	ltr =3D pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
> +	if (!ltr)
>  		return;
> -	}
> =20
> -	/* Some broken devices only support dword access to LTR */
> -	cap =3D &save_state->cap.data[0];
> -	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
> +	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
>  }
> =20
>  void pci_restore_ltr_state(struct pci_dev *dev)
>  {
> -	struct pci_cap_saved_state *save_state;
>  	int ltr;
> -	u32 *cap;
> =20
> -	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
>  	ltr =3D pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
> -	if (!save_state || !ltr)
> +	if (!ltr)
>  		return;
> =20
>  	/* Some broken devices only support dword access to LTR */
> -	cap =3D &save_state->cap.data[0];
> -	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
> +	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
>  }

[Severity: Low]
Can passing a freshly read LTR capability offset to
pci_saved_config_save_dword() or pci_saved_config_restore_dword() trigger a
WARN_ONCE()?

If PCI_EXT_CAP_ID_LTR was absent at probe time (for example, before a
firmware reload exposes it), pci_saved_config_lookup() sees an unreserved
offset with cfg->incomplete false and emits a WARN_ONCE() splat, whereas
pci_restore_ltr_state() previously returned silently.

Caching the probe-time LTR offset or checking pci_saved_config_reserved()
avoids the warning.  Commit "PCI: Save reserved capability registers in a
single pass" later in this series removes the pci_save_ltr_state() call
site, while pci_restore_ltr_state() remains unguarded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D9
