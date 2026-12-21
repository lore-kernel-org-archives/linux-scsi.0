Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889526;
	b=rookle/psn7pojqj26NzbLL9LoxepjsVQLTdQsb5LUk7Hjmk2aWpaUSDa9rUVTuOynHP
	 98ZN5nZmggyKhLCIPOK/vZOPqMclfCKfG0VdP4l2s0S1bNCOBQkEvKoAaGB/AadVIgezI
	 vh77mTVI8JAlEMG3QvUDcEGwCPft/ucEPUts6AkLIsKS0/hb3nCW/7h/BpSudJOEknd1p
	 wgh+vjQ8g1zM3o6Mfy4gtQHi5cUgDke2sKYshAcyaC57JZUs38uBEni5w7KOGCq44NFs5
	 dR0LLw+4iE8QaxqAdJ5AyXDeEGvUtxWrpmkDanmrXHgmd486xY34lwoFTCgr6L1aVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889526;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=oszUgUDca+C8XidQbmG6ncXtFfxYrjWSvBKqinadb6w=;
	b=xohTZ8h5Czvmy1KRNiyWoeEq/lCr9cmBKz085n/ck1v5SCSzBXEdwgf6xyPL2EQcDRMH
	 DRNSpbtrLUfvObJ0TeHUAJZa80522ivt/6MFf2DLcPg5sHm3wahjhfQTz6NnUYvLJwr5H
	 VTtQsv4jrvIC3kwfIq82iBDPdsPgRH+yG1/c+miRXApGIeDVMym3dFPgsdqw3+bSbSz2i
	 GMNHN4Mve71xnstLI9lc5Yhqhfg+8Mu15s6gipiZhxyfSEgigle5Uy4UFrFIs2uvw0+5x
	 eVL8DeTBoXhTf1PRUeQq6NZgUZOz1vMd6T1l8hQ+GIArFdwgc1sI3rL0zikunxKWdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYc6lzd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8A6606A31A;
	Mon, 21 Dec 2026 21:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYc6lzd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29DCF1F000D9;
	Mon, 21 Dec 2026 21:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889526;
	bh=oszUgUDca+C8XidQbmG6ncXtFfxYrjWSvBKqinadb6w=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=QYc6lzd3kM6QUkqc3hjVCQ2AQUx2+Dq3ZdaX4I4veebgla1Tq0qMJ+fHMuqPgEGJf
	 1ujMcUMYhLsfw6DgXEmkJHIc43uXAueiQrgC1W88wGKSiaCOL5I2NCPYWsavBHUFql
	 8nFmGU6xJT9kOcGKK0P8PRRsK8/uTmXKyjGPIAyOnVKfhWVJ0Yyduz0Km8tonM3y3E
	 +uII1JveP9oucKLn8Y1iDS3ESImke5DxFBvR5OC6s/sKNzQiWwwUqo6jz/J1lu8SC/
	 w7C8gQ61Oc2wS3FaISnwhDcQXxZjupNM8NAJ0Ihn6dtRulUbBmq40H/oJkA1ryJiLM
	 dyIl2S2gdgLPA==
To: jiangtianyou189@gmail.com
Cc: James.Bottomley@HansenPartnership.com,  mkp@kernel.org,
  beanhuo@micron.com,  linux-kernel@vger.kernel.org,
  stanleyjhu@google.com,  linux-scsi@vger.kernel.org,
  alim.akhtar@samsung.com,  bvanassche@acm.org
Subject: Re: [PATCH v2] scsi: ufs: core: Clear clki->enabled on clock enable
 rollback
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>
Message-ID: <yq133rqz4yv.fsf@mail.kernel.org>
References: <20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>
Date: Mon, 21 Dec 2026 16:45:25 -0500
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


Jiang,

> In ufshcd_setup_clocks(), if clk_prepare_enable() fails partway
> through the clock list, the error path disables and unprepares all
> previously enabled clocks but leaves clki->enabled set to true.
>
> As a result, subsequent clock disable calls will disable those clocks
> a second time, causing clock enable count underflow warnings, while
> subsequent enable calls will skip re-enabling them.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
