Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534374;
	b=Scd4fCnVPeYyy9IPG7kW1KVSk1UeWe1W25jxvqYkOo5Ll9fhJrfYuWu5/Ekwe30qZG9Y
	 CGbg82ijRwKBq/3kFkc+mxUV5sW8Fp1kMp2HLn4T2o/bWECQjem+SdNgoYCjCxmcZfNsS
	 BFZTD0Wiimhuhr0cGewZPpiBqLCMNmTF6h1Y4bywiaMr+59+K8AL7MN8/uuzaLzRuAAgt
	 L0AlBsLu+TDCdM03Sm0qDVtdQjI4uVEDwwlB/yFfI8VpQyxf/NWFHW3qnsStidmNCLbcc
	 +GrgkRtmn9pgJATp22d52SWYF/j8Hlr3uMvOyupldIwWh8qRVEJJY7/BIbt0T1eNhRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ogCH4D2VZwz1JL4skCi4Nt0McabY1d3HABm5tF23YNw=;
	b=bK5gJ5kAQnjdAMcCHeyXlsTJqeZY0EL/8NnAGeuXzWA2Pz7oEemoufa35GCUsNWwmXnh
	 dDMGFGTuLztNLnzlXLvFds88YbSN9JVyEZR9mEt45O+tcxiy28Q9EE/ro14qLh3cEQ7y8
	 +2IMoNNRC7TRQVIVaPLNVX9RGitMcS2IY2YQ1TWCJ/jZNYZ3kaDmcFPObjhZiFyGCu0kx
	 YAWc+3eq+ffxFwawLY118l5C4vRRbRCYgXyAIOuun/ibnmERFjWpDPy+Hdm25DtCGmHSW
	 x6HAb+j5ueNdgWOUtkM87MzmoB6xQH1l3+2Bmq6s12tFhic1KsoUZ3QFm/fgGoQBJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9CqI7A6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522F6606A32F;
	Sun,  6 Dec 2026 05:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9CqI7A6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A791F00A17;
	Sun,  6 Dec 2026 05:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534373;
	bh=ogCH4D2VZwz1JL4skCi4Nt0McabY1d3HABm5tF23YNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9CqI7A6/OX7Ap5mcPoXWwqGSP4CnEZkyXkAk47s0dSIGQtQuZMEf+p1q4IVQxgnN
	 I0pbHh6Lvv3QWg/BfqWUuhQcSlQLkq46/hrW3PoYeK0cVHauX50pKAHPMWvVXJjyFt
	 OCB5YPJXhFgiG+SZmETJnbB3rtIQwP7F0lv4SQOpxjIALQutprTLDuFtmw6V1DsbxR
	 ZYHUn+WS6qJ7sqMy2MbJbBDvwT5L59Dyq8Hx29sClyQF55/9/5UOjqP3Wgc4YpKNr6
	 XP3Eg/gbahPZxlAEKoH8/0+363vLhFPtUv6FXS8qBqyYQpNvytp6+ZJx0WPt9E8MYQ
	 uXNHpC8c46mDA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Yaohan Li <shunsheng1218@gmail.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Bean Huo <beanhuo@iokpp.de>,
	Stanley Jhu <stanleyjhu@google.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] scsi: ufs: core: disable exception work before removing hwmon
Date: Sun,  6 Dec 2026 00:19:23 -0500
Message-ID: <179653416733.1235537.12448513945039600535.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127072503.3922964-1-shunsheng1218@gmail.com>
References: <20261127072503.3922964-1-shunsheng1218@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 15:25:03 +0800, Yaohan Li wrote:

> ufshcd_remove() unregisters the hwmon device while hba->eeh_work can
> still be running. A SCSI completion can also queue hba->eeh_work later
> during scsi_remove_host(). When the worker runs ufs_hwmon_notify_event(),
> it can access the freed hwmon device and trigger a use-after-free.
> 
> Disable and drain hba->eeh_work in ufshcd_remove() before removing
> hwmon. This ensures any running handler finishes while hwmon is still
> present and prevents later SCSI completions during removal from
> requeuing the work.
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[1/1] scsi: ufs: core: disable exception work before removing hwmon
      https://git.kernel.org/mkp/scsi/c/f38b29f3e677

-- 
Martin K. Petersen
