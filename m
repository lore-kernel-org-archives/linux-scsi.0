Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747485;
	b=rtyOY9Tg+ZQixSIkyvgPV2LwwseeVWjfjfrm0KBak/8tNopjKqPTDPyoan4bEjJGr+Qc
	 g5ZHw0G4+48o+On87Hg5soTouONud2/W/xm/0oa+usXqxGKUoNiJmBgSFIoBhwvzbNO0U
	 BFJoP7Ovf5+dkZDYlb2Na32oefUCfd9mb85EQJ18CWDYwcenR03c3dx4XzYsr/cicpeWM
	 99yvUYPgWf8tHBA3UtzUYBW72A3xblGN2IsjNqZeeNLB84ME88jDAwZGwTxtvOc3vYZT1
	 HIhWUhYR2CkqedN1f2uD0/y/FF7Ew6JdVsl2l750+3LdeQ0F5+0yr+IiGnZk9xUYwDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ECVNMkaOqwN55yXuWTAQzN/EbJfPr8e3xpnpON1xJDE=;
	b=mUSmreJPvxkpP1Fuz9Qbz5ujluAUO9vwZa1vKhzPn237dpR37AokAe5MWCrQy1/8HrR9
	 dxA97i+QVVBz9RklrF4CEIxJwFGlbqweC6uReWJkcVrA9NfuJbgZElk85Um/kk1fwidVc
	 SEvoTFp8kvBsZ3i9KbM+7393UTODD5eRhGYC/cNhPGevrF83V4qx/S0XPIFLQAxgqKLxl
	 nG/11WM2YRGvhhRxD1WDWeZPHSqXh+6S5poqOOuLbuSr2nCEggUXrPSGlW1tgagkO7YJx
	 caU6Rq5Jtetkvpjw47QSAG/ldyWfODHedpv/M6issxGb+Os8AI9LMUjaHZ+fQe0qUqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1s3UNbS4;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CF5606A68B;
	Tue,  8 Dec 2026 16:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CF5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1s3UNbS4
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jkPcD6T1Lzlfvpx;
	Tue,  8 Dec 2026 16:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796747480; x=1799339481; bh=ECVNMkaOqwN55yXuWTAQzN/E
	bJfPr8e3xpnpON1xJDE=; b=1s3UNbS4PRMZtsa2pxeyT3NLYeY1/aIYSU8Mun8p
	g8E249kmI5xSq0/YOXM116/FUpgsLXssYs/FAeJlnzFX3IF7thRKDkOSXMU+1HZC
	IAqUZIQE0niKpnpW/VjsVlN+0Pj6MOE64ngRq60H4/aWrDcBTn6yuqrT4lwSSbnZ
	9ayzIyQb8zzrqn+k9XwHDBsMqxUIe3oUsn4IovtMYmgdXDklMEPgPnYvRnHm45i+
	ghcBgb0F0a8hhvWW5y1hXPjWtcQ6CW91rPa9lRjgdSIATUoROlRCABESoSPzkmAC
	okU902JuQrp81M24RLjzDrPDdntPw+AxHZJ69yW8rx55Nw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id QJv6dRSOoOIz; Tue,  8 Dec 2026 16:31:20 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:20c:4aa8:6b97:1242] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jkPc76qfNzlfvpq;
	Tue,  8 Dec 2026 16:31:19 +0000 (UTC)
Message-ID: <43f414b8-f897-413b-9f54-5398332ab95a@acm.org>
Date: Tue, 8 Dec 2026 08:31:15 -0800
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
Subject: Re: [PATCH v2 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>,
 Randall Huang <huangrandall@google.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Bean Huo <beanhuo@iokpp.de>, Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>,
 Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
References: <20261208023330.1546554-1-powenkao@google.com>
 <20261208023330.1546554-3-powenkao@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208023330.1546554-3-powenkao@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 6:33 PM, Po-Wen Kao wrote:
 > +static unsigned int txeq_meas_loops = 1;
 > +module_param_cb(txeq_meas_loops, &txeq_meas_loops_ops, 
&txeq_meas_loops, 0644);
 > +MODULE_PARM_DESC(txeq_meas_loops, "Number of measurement iterations 
per preset during TX EQTR (default: 1, range: 1-100)");

Since use_txeq_presets (default: false) defines "Presets" as the 8
M-PHY pre-defined combinations, saying "per preset" here could be read
as applying only when use_txeq_presets=true. Consider phrasing this as
"per TX EQ setting" or "per (PreShoot, DeEmphasis) combination".

 > +struct tx_eqtr_fom_ctx {
 > +	struct tx_eqtr_fom_accum host;
 > +	struct tx_eqtr_fom_accum device;
 > +	u32 best_host_fom_sum[UFS_MAX_LANES];
 > +	u32 best_device_fom_sum[UFS_MAX_LANES];
 > +};

This mixes two different lifetimes in one structure: host/device are
per-setting accumulators reset on every call to
ufshcd_measure_tx_eqtr_fom(), whereas best_{host,device}_fom_sum are
per-sweep state only used by ufshcd_evaluate_tx_eqtr_fom().

Since struct ufshcd_tx_eqtr_data is only allocated transiently for
__ufshcd_tx_eqtr() and already tracks the best host/device settings,
storing best_{host,device}_fom_sum there (or keeping them separate from
the per-setting accumulator) would let ufshcd_measure_tx_eqtr_fom()
work solely on the per-setting accumulator and let
ufshcd_evaluate_tx_eqtr_fom() take a const pointer to it.

 > +static void ufshcd_accumulate_tx_eqtr_fom(struct tx_eqtr_iter *iter,
 > +					  struct tx_eqtr_fom_accum *accum,
 > +					  int num_lanes)

@iter is not modified here and can be const.

 > +	for (lane = 0; lane < num_lanes; lane++) {
 > +		u8 avg_fom = (u8)(accum->fom_sum[lane] / meas_loops);
 > +
 > +		iter->fom[lane] = avg_fom |
 > +			(accum->precode_en[lane] ? RX_FOM_PRECODING_EN_BIT : 0);
 > +	}

Consider using DIV_ROUND_CLOSEST(accum->fom_sum[lane], meas_loops)
instead of truncating division. Truncation introduces a downward bias
of up to (meas_loops - 1) / meas_loops in the stored and debugfs FOM
values, and combined with "if (fom_value && ...)" in
ufshcd_evaluate_tx_eqtr_fom() it rejects a setting whose average is
between 0.5 and 1.0 (e.g., 19/20 -> 0). DIV_ROUND_CLOSEST() still
stays in [0, 127] (<= RX_FOM_VALUE_MASK) and is unchanged when
meas_loops == 1.

Thanks,

Bart.
