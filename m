Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694814;
	b=eWpWjpWSx5lXHFtsVShtizwwX8aVTqDBw0Snms4iXfDOH6wrg9xbUakcahKs0enIXGsj
	 TFvhX8hHHwLIyYeLjZ3Q9GLI5fufTRyqjbHuLpmhSnJ4TEPtLzQLPXVgc9zvYiF/1OaXN
	 xvC+eg0VrkDb8vsQ6Jsnw8K0CQnHxJg+++3uCBkgL3TOs2CUmCNVzqfGGuDJChTyRc2xH
	 9p8d3nkg40QCPa9dKpYBjUvHCAlZTvux4bZHF3VwVQeGOFIHl1HUjLp468x4m1YhB9Yqq
	 mws8URHIAZQCfXM0dD5NmszUTHQTBqB6V30mE2nD1C3KNqShuZRrHM/Uiq+qJ0gLjKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mQJWVuhvoiYeudoabXq8Dv0ycXgyQlMgCdotm6sjes4=;
	b=IDXVmbkQDx1yBJm4Z1ZJh85U/VZ8dvSoPOvVMC/wTbxYtchL3FFHlw1vQakOHLss+/UK
	 hTFsDyP5JLMbHvXEcWmvJLbU/mUsotItKNYqwema617feioCpvaQagWmb1csfyilHaLWR
	 9VuTtYMpk/OZgd6KpyiOFbhvH7OH47aSftG9JQPbxqR5G5pFH+s2Qzqrfe1oTOJgBBW//
	 pIlPSvm56AJ+Yk3Vu/f5A7/IIptR4CG25+T1M4izfxS5FkAWjXNRMKchDV9oalqVYksmZ
	 +4I6x5AD3y96UudoNiestz8FpBTBz+j0gOWmTl+elWPkshMOzjeHVKsL/CbB3uVdpsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7ZBAaAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810DC606A334
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 15:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7ZBAaAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFDBE1F000D9;
	Sat, 19 Dec 2026 15:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694814;
	bh=mQJWVuhvoiYeudoabXq8Dv0ycXgyQlMgCdotm6sjes4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d7ZBAaAhu/6y1z1tQiSop55RGcLzsbUPBmrVomu6tYeQf6s+eR+XGOsE4HH8KUmg6
	 sLK10hz2SWep2mzbRsYaV4HtvBHWR1gS/perJO+1RYxh73IALQZFbNpSBemUvWVjhK
	 BbrjpLhiJcbJf/6vhvnOanuTQI1wF1EA/mPCHuyL/bdgBMjkGyaw7snlEl7AW+Is0h
	 sj0fVWffffhc0U3E51RwjbmNw32VVmufV8ujlgVtA9Q906h+fix4AKCMTpVRjvjoO1
	 0YrjG7WiJ0l6zuRo9omALzw6wdnrxPArLVRX2PhIBLXPpxsrdWFm5qy+dAbHujhYOP
	 wSVGbKaR2quqQ==
From: Sasha Levin <sashal@kernel.org>
To: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Anil Gurumurthy <anil.gurumurthy@qlogic.com>,
	Sudarsana Kalluru <sudarsana.kalluru@qlogic.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: bfa: Don't run bfad_im_queuecommand() under the host lock
Date: Sat, 19 Dec 2026 10:40:11 -0500
Message-ID: <20261219154012.3896074-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <5a9c6ae6b1a39df301aa508e4fe5a0e063be86c2.camel@HansenPartnership.com>
References: <20261218164810.3544404-1-sashal@kernel.org> <25cf03cfcd4b89d59e301157253a95134894b318.camel@HansenPartnership.com> <20261219113622.1532093-1-sashal@kernel.org> <5a9c6ae6b1a39df301aa508e4fe5a0e063be86c2.camel@HansenPartnership.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 19, 2026 at 10:36:09AM -0500, James Bottomley wrote:
> Of course, the other possibility is no-one cares because no-one's
> really running this card (which was last produced in 2013), so perhaps
> the better course would be to remove it.

Fair enough, that's not a risk worth taking for a card nobody seems to
run.

How about making SCSI_BFA_FC depend on BROKEN first? If anyone still
uses it they'll notice and speak up, and if nobody does it can be
removed a release or two later.

-- 
Thanks,
Sasha
