Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458222;
	b=nqbuGkI4LOynV2kAVj2OZKP9LKrjyi4lZVD6l7f72DbCZo8JlYLFHWbpg9sCZGQNqlKy
	 E99SS/9xsdqlFzGHFIzjtuIbr4AdJ2Qf9K396tMyNRIpRzBjNKmhRl21sfq1joyu9FOL0
	 kZkujwyVtbcRVcfrVVbauGoWDqQ8HxOSKFTLk6tWoJ2bORcuDfLIULGs/mCedDZAfezEv
	 hRvAEETksdPKMXZT6peyB9gkUnxmVOkc2EPsx+nkcbrfvBOrQWsfLgmbDgTrN+fAAd0QV
	 oZNxJfBeZV883WqqK3TeHe1XbqvXbFWFP2IJ1TVZt1XimBAOmUvISBdP2YFwxgM7+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LHYJzFVZp/QDrsf7ViiKSO1z6Q2TPmfMlwZL+o+Q5Ag=;
	b=lYeO798aLhPaj09v2L6soUN0HUNXFeumqVco0g4qgxGJ24/Wdysh1UFyV35Ga+iSGDbc
	 8sMfrpbOYZa/Kh161gTzhoO+0SX8QV44rjSXEYE6iZy0B82bLfmLhdCKbizM38ZAlvGwu
	 g4Gh/8UIaRSFLYPQH95fGJA+T+91FYIq12iLwZvLfCWy97wBlTo3Iyd+bRfPWCuf/YHs+
	 dW+/RcPSYBBTT6o3arvde9aWR37PoHKFnnD+RhFoWhRsMYxBXhn1FjoBe7GB1eTLjbSYq
	 QiP9yp3AhOWPwpC0T2V7aSl+JgcxodG9Ww2gfSHfFDs/LmKwVdMxsEEvXa2Q2JDcl0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmtSPnme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A0E606A338;
	Wed, 16 Dec 2026 21:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmtSPnme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE171F0156B;
	Wed, 16 Dec 2026 21:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458221;
	bh=LHYJzFVZp/QDrsf7ViiKSO1z6Q2TPmfMlwZL+o+Q5Ag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nmtSPnmeOXkRRiynUJNKik5bJ5oZ/9gCaxN56aeZDJP4vtLK5/FD5FjhRCLtWcCHV
	 92RdQNtEaIXCgBMvNRGPxCmu5MI5vLnhD0Fk07xAfnqppoDLt/eQWcJUGSx+v0nVpl
	 aBP9IKHWSkrMgrGp5UiPUwcXZs3+dShvwymxpoJjPpEnLuIYdvpZnLTyM4CYQSvzYA
	 9HO0Ios2VNkp0VUhlVaLP9i4LFo2ymuaQKZAAARH38+2pdjnaE8T0i5LxdiTBcdbYR
	 EN3Xz6J1T7DvZSnVLqAKxKPyAkl4SlHX1FMHLdISqR1u4TmqsD6NlqXVMcXtuODPjR
	 P9i3jnjiWwzLQ==
Message-ID: <sashiko-outbox-274061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/20] PCI/VC: Save VC state in the saved config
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
In-Reply-To: <20261215215406.985352-18-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-18-dmatlack@google.com>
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
Date: Wed, 16 Dec 2026 21:57:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/VC: partial VC state on early return in
  pci_vc_do_saved_config()
- [Medium] PCI/VC: restore loop walks past VC cap via
  pci_vc_restore_res_ctrl()
--

commit 3c50edd3ac414657f04562f4043b506f4f8e3056
Author: David Matlack <dmatlack@google.com>

PCI/VC: Save VC state in the saved config store

This commit migrates Virtual Channel save/restore from a private
pci_cap_saved_state buffer to the per-device saved config store.  It
replaces pci_vc_do_save_buffer() with pci_vc_do_saved_config() and drops
the per-capability save buffer allocation and error reporting from
pci_save_vc_state().

> diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
> index 5b507207d56d1..2f671ac285f9f 100644
> --- a/drivers/pci/vc.c
> +++ b/drivers/pci/vc.c

[ ... ]

> @@ -200,34 +253,23 @@ static void pci_vc_restore_res_ctrl(struct pci_dev =
*dev, int pos, int res,
> -static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
> -				 struct pci_cap_saved_state *save_state,
> -				 bool save)
> +static int pci_vc_do_saved_config(struct pci_dev *dev, int pos,
> +				  enum pci_vc_op op)
>  {
>  	u32 cap1;
>  	char evcc, lpevcc, parb_size;
> -	int i, len =3D 0;
> -	u8 *buf =3D save_state ? (u8 *)save_state->cap.data : NULL;
> -
> -	/* Sanity check buffer size for save/restore */
> -	if (buf && save_state->cap.size !=3D
> -	    pci_vc_do_save_buffer(dev, pos, NULL, save)) {
> -		pci_err(dev, "VC save buffer size does not match @0x%x\n", pos);
> -		return -ENOMEM;
> -	}
> +	int i, ret;

[ ... ]

> @@ -243,16 +285,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev=
, int pos,
> +	ret =3D pci_vc_do_word(dev, pos + PCI_VC_PORT_CTRL, op);
> +	if (ret)
> +		return ret;

[ ... ]

> @@ -278,21 +313,20 @@ static int pci_vc_do_save_buffer(struct pci_dev *de=
v, int pos,
> +			if (size) {
> +				int off =3D pos + vcarb_offset;
> +
> +				ret =3D pci_vc_do_dwords(dev, off, size / 4, op);
> +				if (ret)
> +					return ret;

[Severity: Medium]
Can an early return from pci_vc_do_saved_config() leave VC state only
partially restored or reserved?

Previously, pci_vc_do_save_buffer() checked the total layout size up front
and aborted before touching any register if the device-reported layout
changed.  Now PCI_VC_PORT_CTRL (and on later iterations, earlier VCs) is
written before checking whether subsequent arbitration tables were reserved.
If a device reports a changed table offset or size on PCI_VC_RESTORE and
pci_vc_do_dwords() returns -ENOENT, returning early leaves PCI_VC_PORT_CTRL
written without reloading the VC arbitration table or restoring the
remaining VC Resource Control registers.

Similarly, if a table exceeds dev->cfg_size during PCI_VC_RESERVE and
pci_saved_config_reserve() returns -EINVAL, PCI_VC_PORT_CTRL remains
reserved in cfg->dword_map while the VC Resource Control registers are not,
guaranteeing a partial restore on later resets.

[ ... ]

> @@ -325,122 +359,96 @@ static int pci_vc_do_save_buffer(struct pci_dev *d=
ev, int pos,
>  		/* VC Resource Control Register */
> -		if (buf) {
> +		if (op =3D=3D PCI_VC_RESTORE) {
> +			pci_vc_restore_res_ctrl(dev, pos, i);
> +		} else {
>  			int ctrl_pos =3D pos + PCI_VC_RES_CTRL +
> -						(i * PCI_CAP_VC_PER_VC_SIZEOF);
> -			if (save)
> -				pci_read_config_dword(dev, ctrl_pos,
> -						      (u32 *)buf);
> -			else
> -				pci_vc_restore_res_ctrl(dev, pos, i,
> -							*(u32 *)buf);
> -			buf +=3D 4;
> +				       (i * PCI_CAP_VC_PER_VC_SIZEOF);
> +
> +			ret =3D pci_vc_do_dwords(dev, ctrl_pos, 1, op);
> +			if (ret)
> +				return ret;
>  		}

[Severity: Medium]
Can continuing the evcc loop after pci_vc_restore_res_ctrl() skips an
unreserved VC walk into an adjacent extended capability?

pci_vc_restore_res_ctrl() returns void when pci_saved_config_reserved() is
false, so the loop keeps advancing instead of stopping.  If evcc reads
larger on restore than during setup, later iterations step past the VC
capability where the shared saved_config.dword_map can match a DWORD
reserved by a neighboring capability such as LTR or L1SS (already restored
earlier in pci_restore_state()).  pci_vc_restore_res_ctrl() would then
overwrite that foreign register with a bit-31-masked value and could trigger
pci_vc_load_port_arb_table() or pci_vc_enable().

Having pci_vc_restore_res_ctrl() return -ENOENT when ctrl_pos is not
reserved and returning from pci_vc_do_saved_config() would stop the walk at
the first unreserved VC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D17
