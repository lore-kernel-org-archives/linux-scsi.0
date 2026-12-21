Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877757;
	b=remvDMkc9ZnBceqxb0qEsyKEpe4QuYQ2Uu0TS3SYP4Y0ulmzbVRDxXko/PDcTyQDQvFF
	 QbapsezESGj2kF4GEo2rO3K7dQMzkCAoe+Gxtp0TOyORpX9ol1XSaM9VzroulRZ5YNKqx
	 OwGk1+MqSlPHYl1IaNldAV75Gz9WtR9JVcM2Po2kwKvig4/lC1ftzyBYQsom2aP+nHrHm
	 tdUKb3QUat2blAe7GztCfwzrVYXNje8XB3VGGAwYTEXSP0YoNSXHqQgy+p52mk5aD0W7/
	 jvVxvtjGrEVGCWmJWwE9EHOG4+44ggRL20OdVmWEunl2/cGWSEdH913qnLSvwbnCfIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X5uvndwd7yetB84xuspLTIPucsX063WsazP4afqjSlg=;
	b=X8sZVif7RISpYO8nk3LdARKh/QijH1wvBGXLlKNpNPZ1JlfBT7uZpSJE8h/MVEoaJSPo
	 6TjpeR8MjleMXCkRQq4ajJkPdSoJWIm8N4Kh/NtC0ZKS8qR0ueI1K41dkHtOUOrf+frtI
	 8wpPaINp2a1zSqQU96yq2moXtZaCqBQ0A9WN1g4Qm0kMxI43LYixFFKHmBrj4nBjZ3MwA
	 FUHd1VPhgoMffcqyfNfEP6mWRIlf21f9mLgrHpHqo0Lw0m7pQdwC5hE4L8cz8PEG4TaTN
	 qfNLpdrz3Sr4YiH1df80/jVqcVKhciBvQ+vzVZCKhF7iCCO9u5nM4AMhQy7veZOIDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctYZLYDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B29606B9B1
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 18:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctYZLYDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9339D1F000DA;
	Mon, 21 Dec 2026 18:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877756;
	bh=X5uvndwd7yetB84xuspLTIPucsX063WsazP4afqjSlg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ctYZLYDCQx31sY2gug9OVxooQJ49wechDNUyAgPneT28UEawcAMWesw7naIV6ehkW
	 XZK7aN7gnhLZScZVyhU1xnCzsRY63wXxSTu7zTXOI8VHb+VnRDWS5IEHh9bXuw+uWr
	 v4yIZ01CyGtKQz5C6Q38gTggc6Z5yBWghxise7I4w/5k8647DVEXGWGRAWejG9p8rQ
	 mImnKVwY1mISlQuTPnSpRVEUphIQ+iwlQhBu5pLvJkV/1ci/SJupLLVvPW6aTg9plD
	 Xn3xiw9KiRt3GHI6u5yUIR7bp6C4+wf+q0ExT1G1X1b/EeLAwy8kldzp8BFf7GBSmu
	 Vhcc4PeFNcEog==
Message-ID: <sashiko-outbox-282433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/12] scsi: megaraid_sas: validate firmware
 device/target IDs before array indexing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-2-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-2-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 18:29:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: megaraid_sas: unratelimited dev_warn() in firmware device
  list loops
--

commit d819dcddb66432cbcec9ee8209d8a538929cae13
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: validate firmware device/target IDs before array indexi=
ng

This commit validates firmware-supplied device and target IDs against array
bounds in megasas_get_pd_list() and megasas_host_device_list_query(),
logging a warning and skipping out-of-range entries.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 5e1aeec96a4d1..4d3960a318387 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c
> @@ -4726,16 +4726,24 @@ megasas_get_pd_list(struct megasas_instance *inst=
ance)
>  				MEGASAS_MAX_PD * sizeof(struct megasas_pd_list));
> =20
>  		for (pd_index =3D 0; pd_index < le32_to_cpu(ci->count); pd_index++) {
> -			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].tid	=3D
> -					le16_to_cpu(pd_addr->deviceId);
> -			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].driveType	=3D
> +			u16 dev_id =3D le16_to_cpu(pd_addr->deviceId);
> +
> +			if (dev_id >=3D MEGASAS_MAX_PD) {
> +				dev_warn(&instance->pdev->dev,
> +					 "Skipping PD entry %d with out of range deviceId 0x%x\n",
> +					 pd_index, dev_id);
> +				pd_addr++;
> +				continue;
> +			}

[Severity: Low]
Should this dev_warn() (and the two matching calls in
megasas_host_device_list_query()) use dev_warn_ratelimited()?

A misbehaving controller can emit up to 256 warnings per query here and up
to 512 in megasas_host_device_list_query(), repeating on each asynchronous
event.  Because both loops run under instance->reset_mutex, unratelimited
logging can stall slow serial consoles and delay controller resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D1
