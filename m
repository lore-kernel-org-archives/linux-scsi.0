Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817199;
	b=boHEZuRC8m6r4Qx1L/UUsG0WYcRNrRShMf2Kvzbd3YsVyJuhIjFKTannA6qwNuAXLis8
	 qUV/z4IccI21tkiC/C9f16GIkbWlCHwNdTFpgFPP8tCAashY425niRxCM7WWtM0fDExpM
	 +ncnCfjig1i8SmVmwOpHY5D/i8NGRZXOtDpEgL+r0RQ7DcVDr8aEt2c5KurTOK028Zcmp
	 eWc0ppfKdzKV7p4CXKcSQ8EBMchLx6/DiHw4YRqZg8cjAjGmoQYB71iPajQWKrmY3hGdv
	 o4otx7bVhjt7kLMro1MHWBHTbgdc3wQZ7QVAsm/ntVIJuX1PKTGDlyJEiUf40paeCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T6BuOArbccOGTVz1ykLV8cHH9PaB3KC5sxDAcdz2mo8=;
	b=L9f7xPwU7Gi6SkdnCsndqQ1hTms6EiPiFZeXOIegABcQB6sggIf6EZ06KzGpOuozE2Hr
	 Unl3IvOFjMH8cA1k6wVaKL909CSIHft0uHrHKm0RjdWqmaMqyy7BqsSTo+tJFLYGwdLCW
	 57NbcTbRvFhpiBpoBw8UbLLbD19vsXEUmeFmC5fYmFLWp1QuWcAWV/A6odIDV6f1BME9l
	 cQFnOM3IWr/zm3IqsSW/yZehEQ3Yitv6DRAX3OHjDn6TqHehcPZldh5Z1nR0zCMH4aFpf
	 f44gh/Oh2IW2P2IVLF5BNPcc3vfgD0ODAVrk6HBzdWzkjUKHe97pNCR6N+1+9YxjUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iYOZ/nTB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1603F606A334
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 11:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYOZ/nTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3EC1F00A07;
	Wed,  9 Dec 2026 11:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817198;
	bh=T6BuOArbccOGTVz1ykLV8cHH9PaB3KC5sxDAcdz2mo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iYOZ/nTBNFb+8GTdcL1/+wp241xo5e2dCFLF42mCrlPxtnGHinV1vB9DnmKcUmX3c
	 c87otHvObsXHncu2Km6POyJbRzfLyF4WXQQ7k3JiAZEFr2ngBDxkpwMQ4LdBbVQrcW
	 iPZGYICmUvGPC8F93E3FT3w36UJhUMyshS9AwsGVc2yXi4A0z1AnPoCDm7G4hguoOx
	 E4JhdOSG3y3qShcueCNes/d8beoKjeelCuwJ7KLS+b4ydX/xPBrjbjXudEGpkn6oRx
	 G0yvaCLTNjDU4aeW1r9n09yHnBsj55cNXLSNMIHf4UwnwalYOnGhdw6AHLfhD56mOT
	 9wXLF15jGhxcg==
Message-ID: <sashiko-outbox-258641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ibmvfc: restrict trace attribute to root
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raman Singh" <raman13@linux.ibm.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261209114744.281053-1-raman13@linux.ibm.com>
References: <20261209114744.281053-1-raman13@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 11:53:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ibmvfc: missing Fixes trailer for trace attribute
  permission fix
--

commit 3956652436457fe6060bb32008d5c788dd00beef
Author: Raman Singh <raman13@linux.ibm.com>

> scsi: ibmvfc: restrict trace attribute to root
>
> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.
>
> Each entry in the buffer is a struct ibmvfc_trace_entry, and the first
> member at offset 0 is the raw struct ibmvfc_event *evt pointer. Reading
> the file therefore hands unprivileged users 64-bit kernel virtual
> addresses. Disclosing these addresses weakens KASLR and makes other
> kernel exploits easier.
>
> This can be reproduced by reading the file as an unprivileged user:
>
>   $ stat -c "%a" /sys/class/scsi_host/host*/trace
>   444
>   $ su -s /bin/sh nobody -c "head -c 16 /sys/class/scsi_host/host1/trace"
>   <binary data containing kernel pointers>
>
> The trace buffer is a debugging aid meant for developers and
> administrators, so there is no need for unprivileged access.
>
> Change the mode of ibmvfc_trace_attr from S_IRUGO to 0400 (S_IRUSR) so
> that only root can read it. With this change the read above fails with
> "Permission denied".
>
> Tested-by: Maram Srimannarayana Murthy <msmurthy@linux.ibm.com>
> Signed-off-by: Raman Singh <raman13@linux.ibm.com>

[Severity: Low]
This fixes an unprivileged kernel pointer disclosure introduced with the
ibmvfc driver.  Should this include:

  Fixes: 072b91f9c651 ("[SCSI] ibmvfc: IBM Power Virtual Fibre Channel Adap=
ter Client Driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209114744.2810=
53-1-raman13@linux.ibm.com?part=3D1
