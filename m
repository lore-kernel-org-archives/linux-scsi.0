Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307526;
	b=qj6u4xaAb0/YFs2HdEP9HqU5WWS1JD9muPM2exy/emcyWrNhXAyisFcXCIvzRPtABx8n
	 7SP8Z/R/V73xfHHEA37fYEj45wk6tV658hPR9ZDBOzugTefP9j23c44ALiripTKG8PU/7
	 NbvNeYt1EOk/oCMbYoijCujMgsdt4RVYpABBAZxMvdEYj/ZMGgI/dZP0D+ti/ypK/fZjE
	 j6ycqhQQoTWUzpVi11SFOwVvvGRGU7OQ2XJD+wmW9tm965zgH/dkFUG5b1p86n/IbJpfa
	 qSvhJn/35+Xs3I8oCeNWGSyKmQihBWq6s7ecDdXfKRrbqy6kCCrb/Whc1YjyiLPmt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307526;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=cT4ZnxSnuhZh7rIq4A4Rme3XuqXnZuEHMtF4Em1A/NE=;
	b=FKoAnur2gOrn29WDKD0Dkw/kCUsFI/Suy6XjGjSO+wVZSpE5+8Um6k40UxDxQo4/6eNv
	 vXUT8EtE8tXvi2Xxf3dtH3wV5AeDbpJkizwEaJ7RZrgeiHcYynEt+jPtrn22tYj037svD
	 maYxy34spmN+U+fNEzUUcrB6/2weMC6d0vyS7G23FZDD7jlpXCVQhfdeFOFP0lwA0L5Xl
	 X3CG8W8YL+eQpeMrtR4FBLXjoep5vgxK8A4G0NS9FgDTBjMVWH/Hr9n/5yJRzNb3PtJyl
	 KzZJoUnRqUktChR781/Es0nPGGeTJYqswh+KkkpElTiswWp3dBCOIJYE7k0YpxOCn4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWTTobsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE14606A31D;
	Tue, 15 Dec 2026 04:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWTTobsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013E21F01564;
	Tue, 15 Dec 2026 04:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307526;
	bh=cT4ZnxSnuhZh7rIq4A4Rme3XuqXnZuEHMtF4Em1A/NE=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=JWTTobsDMZfUwk5WiEBlaWGRw0oFj5F5ohwsbzWrZGj7SvmhzRnCQEsXpBCndc8Hb
	 hAZ8As9r26FqJwrVEDIeJuuJcIS9LvWykkq4ehCsSQxP+WIj/qqPpBhrtYaMd2ky7/
	 wWq/5rsJHSQiFzvX4Kwnhsduh+ZceYfRbJnafYoyYIaycFcTeMsbH7+aa+u57iEO8+
	 yvBcgGW9wa6g4rwmYGfA+gVCFzkAYHm9odT7MuZEhyhPg0WRlUjbyTifARQoGgi+IU
	 JdenzTdOSThXYuYR0OAAuz4Vgxn8uxHAioGVBhWxi3aDzYKJDQe3lqGOEBSRB8HalB
	 EG23flinkpT7A==
To: Ian Rogers <irogers@google.com>
Cc: Nilesh Javali <njavali@marvell.com>,  Manish Rangankar
 <mrangankar@marvell.com>,  GR-ETH-Storage-Upstream@marvell.com,  "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin K.
 Petersen" <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH] scsi: bnx2i: Copy isid_lo and isid_hi separately in
 bnx2i_process_login_resp()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261214181252.528192-1-irogers@google.com>
Message-ID: <yq1ecbj429z.fsf@mail.kernel.org>
References: <20261214181252.528192-1-irogers@google.com>
Date: Mon, 14 Dec 2026 23:05:24 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Ian,

> bnx2i_process_login_resp() copies the 6-byte iSCSI ISID from the login
> response CQE with:
>
>     memcpy(resp_hdr->isid, &login->isid_lo, 6);

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
