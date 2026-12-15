Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305472;
	b=obBzUcYSnm3XrjOFStAj2RrndXtekQwSZAyMbygdj/M+PcNfd5w72K8YK0a+ktSa77+l
	 HH0RS8aQDrn7RXjR1KLXPkxBUOEnXdjKlV0dR3+o0SiYByqcqz0os8nn6XRuMD3lUkRw1
	 3c0TUTQPgehf4hyzBcVAQPGSLEzBSiKFYoJBHVd+uBX5sx5vCinnfwkCccL5V+n/Qc6zf
	 OMmLQaqhNaebweUfJHzv+ByATBY/NCj108Vd3onDfudFm6nOs/QehYVrfW959Rn4fodO6
	 jwm/NIUR46+QtDMRF/U7uYIr5xbPmpsmcGqXB1xk+bST5s8wEQb6tdzmpMeFGjEUksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305472;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=BAuLnfQLQ4RhTyu7CbnHimPcaxRJx6rzjV8VAhAVodY=;
	b=WOSLzwmS4PK370iGUiGf0wQW02JCXEUVlk/VOWEqq2BHbmuHAYVl30xutczpa3MLqZaD
	 pGkXRSP7T2tevEe/ILZe8ZR1F98dBt2/km6Qyt6HP2kBiNCLHRd3jaSf2e9unXtBphCyN
	 DmKJELgpWMhds+TK6B7cxN8f+z2TepysqGyLypR/KJc7qeSedbQhJ6BpKsyuy/ZVROe82
	 IsirM4StypxdySThvLJ7RSGMkwvAcd4U3te2tK2wxVJTyMPkl5n3G8HD+xNVwbcFXAF1H
	 vcypk8g1S3iDCHQA9VF5yTVu64HZwdDoHzrGnfUQs2Yus4jIAZtF3/fjfaGvqmcIcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkRLCf5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420E9606A31D;
	Tue, 15 Dec 2026 03:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkRLCf5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8B71F00936;
	Tue, 15 Dec 2026 03:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305472;
	bh=BAuLnfQLQ4RhTyu7CbnHimPcaxRJx6rzjV8VAhAVodY=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=gkRLCf5grqxxVyACLKBMYbtJRZGoNVGQNsF9Us6RRbhVSrq1oGFET3czjTiENH07q
	 GrdxjWikFDESISdEGcH7zyRmlFJJ8hVYsPWDZly3/eq7GjqgV6OmJMKgW9WHPqGBtO
	 Xo0/QqoElWfRsUTOOo+Siw2xmnc1qFJnc9VIv7jTu5Y9EHCmwBoJOEighgAY6WEhx6
	 FnqLQguI1ezdVcF4qM8eJem/Gh0q+Q2u0BTs/R6KaGwvugpyWfbRvaxIrCdFOenoUa
	 u5gG0WZgKHPqD6EJ0ro2OWhJKln9oVQYRY5ikCXuEcdZ5CcdMQ/CtDqAtVRQHT9qRB
	 oct7iyOQ1GgzQ==
To: iasnezhkov@gmail.com
Cc: peter.wang@mediatek.com,  martin.petersen@oracle.com,
  James.Bottomley@HansenPartnership.com,  chu.stanley@gmail.com,
  matthias.bgg@gmail.com,  angelogioacchino.delregno@collabora.com,
  louisalexis.eyraud@collabora.com,  linux-scsi@vger.kernel.org,
  linux-mediatek@lists.infradead.org,  phone-devel@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/3] scsi: ufs: mediatek: round scalable clock bounds
 to clk_round_rate()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261207060537.91526-4-iasnezhkov@gmail.com>
Message-ID: <yq1tskf5ifk.fsf@mail.kernel.org>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
	<20261207060537.91526-4-iasnezhkov@gmail.com>
Date: Mon, 14 Dec 2026 22:31:10 -0500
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


> ufshcd_devfreq_target() determines scale_up via an exact equality
> check against clki->max_freq after rounding the target frequency. When
> a DT freq-table-hz lists a nominal value that a PLL-derived clock
> cannot hit exactly (for example, msdcpll_d2 on MT6789 delivers
> 191999939 Hz for a 192000000 Hz DT maximum), clk_round_rate() produces
> a rate that never equals clki->max_freq, so devfreq scales down once
> and can never scale back up.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
