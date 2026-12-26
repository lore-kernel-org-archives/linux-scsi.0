Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273508;
	b=GWITWke6pxWbxdRGpDFK1ID0f9jztNsotJoDwXb6V4SD4J0j73NebYE4RjfbLI1dgTe7
	 i6QKbfZFhIkiax0uFDQ4JgrzVlrHab3cOTRLEzkPhQQSxs6293/fx7RO2CZ4psIyKxVy9
	 SVeowUxdSpZmj/iASK2I6CIxrSUToxJybGrfYNEcAv/6O9baWNOXWXoIY/eFFGGQVhdLF
	 V5/wT+K+hwYn2S82TGoTfxn5VfwXd76ZjX6Ohq7/FtHtL+g45RzAgtylrr/dCrl1KzcGn
	 jfYkRLiS8D7hJZmXXOrS5JfHku4Bc24eHbROntZ+jkUV5IQQafh/rc97LLBa9AoSl9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+LzIz3i6L8QukRagb1x9gbUtdpnyMXh+BJf7AYhiKGc=;
	b=z6LPUbxz25XVmtJKcgu6ouUJEFN6+LnjosYcMD7jlktEkrHkra21KTuzutn4NAm2obG7
	 c4dRCGJHvKWAiihoDFUVoqMG29Xk0BeZPNe0eDfq2GGKZhmCXW7E+Qx7ktl2IzP4bE5hj
	 ye3JATnM+v8CRvvEYulys88vvn0ZVKgDZSnr5Yl01QMBKJM58tKZoRm5iHBnADKZzYknD
	 HegbFgr3rHWcUDfWDPEav4G8u41Le4Ajnu25Ohqi2uXtNJXZ4hm3Y6VGgnkbHKDAQxpx4
	 Fl8WvoToeqCNuYIQnxxunyF0/myTx7OEhYEA3wJzJhajt1im9X3hhedwYkFUvilbpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLOxheTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA33606A31A;
	Sat, 26 Dec 2026 08:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLOxheTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08521F000D9;
	Sat, 26 Dec 2026 08:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273508;
	bh=+LzIz3i6L8QukRagb1x9gbUtdpnyMXh+BJf7AYhiKGc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZLOxheTdsZWLF/pGelMKlx/WSKg8tEk6wgWRCEO0L1BCj8PYEAL8mYiiompJMy3rk
	 NnxO+dQw0a/Q05/SSjXj8vc3OdlOdIgg7Bb8AEwa538IPhspN3vKLegj3sUMac+Ysk
	 lMz7J5byuHynr9ZyodicEIu1rSt5nEpGHsHVLggMTsYdyDIQqfKxyLiOacKrxqkNgM
	 AeQiO7nA8J6Mt85qfKYIaZ8PNCIbd6rY8tzhnh2/FqL5cP09pj/LSDG7D/r5bHKVxh
	 39qRvcstBYYsDDQN0iH+Edrvo7VQrG1vYxu33JOAMi0Li0ktOzx0yq4PrVcXVxstOX
	 AHuriku2NHkvg==
Message-ID: <sashiko-outbox-288735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/15] scsi: ufs: dwc: export CPort connection setup
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-blazer-ufs-v1-10-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-10-b40144510d55@linaro.org>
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
Date: Sat, 26 Dec 2026 08:25:07 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] scsi: ufs: dwc: unnormalized positive UIC errors in
  ufshcd_dwc_link_startup_notify() [1]
--

commit 9047f8db3906800887a3c444bd1887e7870f313a
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: dwc: export CPort connection setup

This commit exports ufshcd_dwc_connection_setup() and adds a
host_id_valid parameter to control local N_DEVICEID_VALID and peer
T_PEERDEVICEID, while keeping ufshcd_dwc_link_startup_notify()
programming the same attributes as before.

> diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
> index fa6ef641e4c11..26c66da3a0763 100644
> --- a/drivers/ufs/host/ufshcd-dwc.c
> +++ b/drivers/ufs/host/ufshcd-dwc.c
> @@ -125,9 +125,29 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
>  	return 1;
>  }
> =20
> +static int ufshcd_dwc_setup_cport(struct ufs_hba *hba, u8 peer,
> +				  u32 dev_id, u32 dev_id_valid, u32 peer_dev_id)
> +{
> +	const struct ufshcd_dme_attr_val attrs[] =3D {
> +		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, peer },
> +		{ UIC_ARG_MIB(N_DEVICEID), dev_id, peer },
> +		{ UIC_ARG_MIB(N_DEVICEID_VALID), dev_id_valid, peer },
> +		{ UIC_ARG_MIB(T_PEERDEVICEID), peer_dev_id, peer },
> +		{ UIC_ARG_MIB(T_PEERCPORTID), 0, peer },
> +		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, peer },
> +		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, peer },
> +		{ UIC_ARG_MIB(T_CPORTMODE), 1, peer },
> +		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, peer },
> +	};
> +
> +	return ufshcd_dwc_dme_set_attrs(hba, attrs, ARRAY_SIZE(attrs));
> +}

[Severity: High]
This problem wasn't introduced by this patch, but ufshcd_dwc_dme_set_attrs()
returns raw positive UIC error codes unchanged [1], and exporting
ufshcd_dwc_connection_setup() now exposes external callers to the same
behavior as ufshcd_dwc_link_startup_notify().

When a DME attribute write fails, ufshcd_dme_set_attr() can return a
positive UIC error value such as UIC_COMMAND_RESULT_GENERIC_FAILURE instead
of a negative errno.  Callers checking for negative error codes will treat
that positive return as success and continue with an unconfigured link.

Should ufshcd_dwc_dme_set_attrs() normalize positive UIC errors to -EIO?

[1] https://sashiko.dev/#/bug/linux-5260ddb8-543d-4c4f-87b4-1451c5261067

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-blazer-ufs=
-v1-0-b40144510d55@linaro.org?part=3D10
