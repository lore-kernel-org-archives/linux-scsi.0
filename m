Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458214;
	b=KjUmDpJJQcMvk3K/iggzFoowqC+tmOah3oBgg5OTxFHhpKM0xJ6lS4YqRw0mvIe0zjz/
	 J3VLx7fMtCVAkvC4dRVxkw+sS/R/JiijEE8SRPfdddDj28U7TfnA7UT3YJiBFMiu7lmRn
	 d7VTTQXqh7vYH22xbs1h5rSn4RGbaW7k32EnxQuD76M1a6e73AWPY1JnMdp6FSUA6kcZe
	 XtIN084Kw2GmkYjP9JCKfXxRL8ZPIOTvw5dcfeUHTkt4fZ3C1MP8eEZNov2QbfrvPRNDq
	 rpeFXI1swRYT5GrUAYP65Z/V7hrTR/Ymkxd9J1UWOnIYIg+TykHTvPyUwWsfp/C0YbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1hK0UiyIEkEjUOMiFxNtTF0h45muBVCFQNUuwSIoux0=;
	b=M6DT5EqeKhAlsbHAd+y9Q66edaHBo2GOjpAr0Ua/4ujkt71TcQOUbLBhzlBhf9+cwBZI
	 m3R191cm/OLBO+Ji+1VmzC9zF+YnU7CjN6opLbatKKNExZcfxMUT0gObP7rQysiRJqGEZ
	 vfeWm7ZMZSf6Zb0IfezobP/62msLqIuGRIiUsCAYT1nwXMsz226LCk0vo2ySQcUQNyQsX
	 yzqEdN9UxxHx4m/0pc75KeeRinT4ik6VR7jsqUY2fCsq9/q+glXavskIlGFVJBFHbHV0R
	 VcgHT8Mp3ovwdpaa1rS/VCQaYqsUHKsUtIBLVux1c1xVEt14nH5RfWloZh/7fTRKOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1Diw7C1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D8A606A339;
	Wed, 16 Dec 2026 21:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1Diw7C1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C61B1F01562;
	Wed, 16 Dec 2026 21:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458213;
	bh=1hK0UiyIEkEjUOMiFxNtTF0h45muBVCFQNUuwSIoux0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l1Diw7C1fdqfI9dTzRb/Hj8ZDpZpm+feLyYuoUcj3tMFFscnoDUzkWC2QQvBw+qVX
	 ZfWk1ITKRrw/hX6CwmTS86yb/jH49BdG/lwQcvVp2tW6m7JStNx12johz2TqkW230A
	 PTN4583BTbe3Z1iHBfokdnZyvDgr1mirxAUZtBaXErNzRhabmYNgT/nJZ2hKSkWZMF
	 mbQ+jCzZfHCS9rIPsdKrRA4IRNZrgaSHlcHVG5HBCnTaQ/muZ9k6ryVCsZX6L2qH7h
	 1VMaiZScRTNZ5y+QXvorAF0+/LC08BHRbzfhMYINdFm70qVcFtVm0g8wGOg/Z6q+ss
	 67muie8XTk0LA==
Message-ID: <sashiko-outbox-274052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config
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
In-Reply-To: <20261215215406.985352-9-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-9-dmatlack@google.com>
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
Date: Wed, 16 Dec 2026 21:56:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pci: PCI-X save/restore re-queries unreserved capability
  offset
--

commit 6a1ba3d9dda2d0ff6e87af77d0c0796fc6de5d3a
Author: David Matlack <dmatlack@google.com>

PCI: Save PCI-X state in the saved config store

This commit converts PCI-X Command register save/restore to use the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 1b4028de81c10..c8884ce2d2f61 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_d=
ev *dev, u16 clear, u16 set)
>  	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
>  }
> =20
> -static int pci_save_pcix_state(struct pci_dev *dev)
> +static void pci_save_pcix_state(struct pci_dev *dev)
>  {
>  	int pos;
> -	struct pci_cap_saved_state *save_state;
> =20
>  	pos =3D pci_find_capability(dev, PCI_CAP_ID_PCIX);
>  	if (!pos)
> -		return 0;
> +		return;
> =20
> -	save_state =3D pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
> -	if (!save_state) {
> -		pci_err(dev, "buffer not found in %s\n", __func__);
> -		return -ENOMEM;
> -	}
> +	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
> +}
> =20
> -	pci_read_config_word(dev, pos + PCI_X_CMD,
> -			     (u16 *)save_state->cap.data);
> +static void pci_reserve_pcix_state(struct pci_dev *dev)
> +{
> +	int pos;
> =20
> -	return 0;
> +	pos =3D pci_find_capability(dev, PCI_CAP_ID_PCIX);
> +	if (!pos)
> +		return;
> +
> +	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
>  }
> =20
>  static void pci_restore_pcix_state(struct pci_dev *dev)
>  {
> -	int i =3D 0, pos;
> -	struct pci_cap_saved_state *save_state;
> -	u16 *cap;
> +	int pos;
> =20
> -	save_state =3D pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
>  	pos =3D pci_find_capability(dev, PCI_CAP_ID_PCIX);
> -	if (!save_state || !pos)
> +	if (!pos)
>  		return;
> -	cap =3D (u16 *)&save_state->cap.data[0];
> =20
> -	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
> +	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
>  }

[Severity: Medium]
Can re-querying PCI_CAP_ID_PCIX in pci_save_pcix_state() and
pci_restore_pcix_state() pass an unreserved offset to
pci_saved_config_lookup()?

If a device's PCI-X capability was absent at probe time and later appears
or moves (for example on an FPGA device assigned via vfio-pci),
pci_reserve_pcix_state() never reserved that offset and
pci_saved_config_lookup() hits WARN_ONCE(!cfg->incomplete, ...).

If the new offset lands in a dword reserved for another capability,
pci_saved_config_restore_word() instead writes that capability's saved
data into PCI_X_CMD.

Commit "PCI: Save reserved capability registers in a single pass" later
removes pci_save_pcix_state(), but pci_restore_pcix_state() still
re-queries live config space.  Caching the probe-time offset or checking
pci_saved_config_reserved(dev, pos + PCI_X_CMD) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D8
