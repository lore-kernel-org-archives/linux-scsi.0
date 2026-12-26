Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298732;
	b=2i4Fz/6HqD/C0PLpV76UNeGfH7wAmAW8/KpUdBPJM9OpSfmaBvI5Kd09NUbILW/onwno
	 Hv0N3xNezUoUcQUZoDmnYyUYWdG2CBM/iqE5LfX5hEW4huMr0H/UeMmEcmeIitnSKK6r2
	 KItrZH5TC1P6jPfdAzrTc1xqpbs2Nz4xWZ7HvKfBM5qUizU5/kRu9fPqwMMZ58pdWzefx
	 mf/pZXKTsTfhRJVOYjfBHQyt1wOsXYDAvtPqF2MDx4Bx+JF2WtkgHd35TYq+nWMGhq72O
	 mCVIEneD1gHBFQuUs0TCm14juZXpxQntpCHjLYR7EJTX4zWdBRKqaMkIUMQdlTbOb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VuF5PsHyU+5Cu+pSNwi4LnB8rS0dbLJJ8uLOJKtXiSc=;
	b=FVREagKmaQw3ZNk58KMtGqcqoRDDnH9wkmVfrcL+mrLjytx/Fe4indJwcSvZOaQd3NVk
	 ppG3g0dZfDZxqGW+s9oxm03Iq+exhjkfL75h4DNUKsgUVVtp+1NwXCUmQqvDo7Z7R4xXo
	 au3l+cFO7JxRawXnP82JM5bGQCHGY95q+M83Wi0VRo0eoKNJN/ZHB9qYFUir/GQwv52/l
	 gTx6is7J0riKHr4uHatvviEuj39pfqaaq82lfEJ4Zqsll/p5CEs595X8D8lGSmZLSwrO8
	 pGOwp/qUE+iYQvvslWzl7oqqseLAXGx8Dx7e1xOHs95MnbaFgfdQlW1tatdsBgvpP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=v4cTLjb2;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530A4606A31A;
	Sat, 26 Dec 2026 15:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=v4cTLjb2
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxRHv4S9Dz1XM30r;
	Sat, 26 Dec 2026 15:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798298727; x=1800890728; bh=VuF5PsHyU+5Cu+pSNwi4LnB8
	rS0dbLJJ8uLOJKtXiSc=; b=v4cTLjb2hjQpgUlTZH+MiNJeDE+lbeoHybKebVm6
	cN3PU5rvrDNPHbFpO35vAyL6G4ASp9cbAqDyJ1gyxZbv5e7AVPp+1wYUoYIJDKMS
	pEvqJmWAEPxvhTBB8GINaScirC+IZ0d+I+SPTwh+7r44aucLFxa/IA7mdqLxM/Tw
	fbHYGiI6k9JOuNRGbsTfT9Qzu8jDdE6YumS+oDDD8/g2PxLKUt2hvqEuWspiVBmf
	ZeuyQolcFcJjymvs5Db3IR16O8fq7gEvN/8k/UDy5Rh/UURmBI0AEtwoPcS/W2ap
	1t00idSedpr3YWEgpaNU2hGTviHN3o5JRr3veYZJYNfZdQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Z43hmguYZngn; Sat, 26 Dec 2026 15:25:27 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxRHp34Blz1XM30n;
	Sat, 26 Dec 2026 15:25:26 +0000 (UTC)
Message-ID: <c905df5a-6093-481c-8043-d9d7247a9f95@acm.org>
Date: Sat, 26 Dec 2026 07:25:25 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] scsi: ufs: core: hold host_lock for active_uic_cmd
 write
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>,
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>,
 Sahitya Tummala <quic_stummala@quicinc.com>,
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>,
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, stable@vger.kernel.org
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
 <20261226-b4-ufs-core-fixes-v1-1-489c59519a1e@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-1-489c59519a1e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/26/26 12:04 AM, Andr=C3=A9 Draszik wrote:
> Concurrent interrupt and clock-gating readers race with the unlocked
> store to hba->active_uic_cmd and can observe the pointer before writes
> to uic_cmd are visible.

This is wrong. A completion interrupt is only generated after the UIC
command completes and writel() already guarantees that the
hba->active_uic_cmd write completes before the register write happens
and hence also before the completion interrupt is generated.

Concurrent clock gating code should be serialized via hba->uic_cmd_mutex
instead of the SCSI host lock.

> @@ -2604,10 +2605,12 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, st=
ruct uic_command *uic_cmd)
>   {
>   	lockdep_assert_held(&hba->uic_cmd_mutex);
>  =20
> -	WARN_ON(hba->active_uic_cmd);
>   	WARN_ON_ONCE(uic_cmd->argument2 & MASK_UIC_COMMAND_RESULT);
>  =20
> -	hba->active_uic_cmd =3D uic_cmd;
> +	scoped_guard(spinlock_irqsave, &hba->host->host_lock) {
> +		WARN_ON(hba->active_uic_cmd);
> +		hba->active_uic_cmd =3D uic_cmd;
> +	}
>  =20
>   	/* Write Args */
>   	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);

My opinion is that the above change obfuscates the code and doesn't fix
anything.

Thanks,

Bart.



