Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408888;
	b=p9PqKbHKgw05ptXGJYQ38WqOKMh5Khw/yrq+IJ3+zj8eoIdBrW7Uy5ALNahpQuaLvxiF
	 OO+urub1QSm1PZNXgz0XFG10JkjHTIwiWYRGZzOODOb7aP5myewFzDt6c+ADlve2Jrwsl
	 Cx5LosJ/IbO7JQv49+wig6h8Mf1Blqa4s+PD3U8BshcFCtWaZ/OfYdBsyS26e6jsydsO9
	 eeiYBdKqpCpvAa6YLGf/OydMS6CzthHL2p5Q0ssNJo+SKldblEPYyUYjH5e3JQyT1rmLN
	 xU+yX4Qu4wBitgLdvE6AH5TbRLQVCfeGXyFbO3tojrmmq0h4CbVCFlqQsI3F58V9lFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408888;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=XCNRE7hyDvhxYxT8/FVR2t4vFUw1b5PyBGBHjq7vc6A=;
	b=3CsHLZgc2aeybR9E9AsZlnbgicfOF5aN3Mxm9QReB+woR+HMnWQRu7O93VNvPsyPTluh
	 F7u7lKoFvV+ZlzknX0BbWfVegUzy94WWRS6TICcK57MTAE08E5je5MjydlJjzZL0IsDpK
	 siROTAxuVsAurl5lDUMyPwrNv3Z63UjCglSkbXRD+bNFrlcXCfobe3QsGBsw8glY23eT5
	 lJxiu97u9ImTH73lNWYwrL2rMwa23zQTXssIGDnBDEtYHMNfEwQVWaOJRWpNtLMg4JRtI
	 8GVo0z8hhNoDkgHj5Jd2TCelKYPDa+mEmAti4bq4ASq4AM1y7slsnVYtu+FXxEgunKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6LrC2T2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E1E606A32C;
	Sun, 27 Dec 2026 22:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6LrC2T2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D461F000DA;
	Sun, 27 Dec 2026 22:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408888;
	bh=XCNRE7hyDvhxYxT8/FVR2t4vFUw1b5PyBGBHjq7vc6A=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=Q6LrC2T2LHLkS6przQb/AL1yvaVmxkmBkJsoUIUsz+7ZtDHeYEQnOWhbDP4yQn0eQ
	 ZqbPRitgb07+EkVkZVMEQ4/y3U9WD/Nqn4w3MgtDRdzvPLJ7x1Q6ZIQsDTDJOBZSw3
	 KvG2pZZczKHO+a5vuXO5qM1yOR3pqUJD4I8zzVp7Aw0irJqC/zd7TQbZFLkh0FvmM1
	 VqKiKRZGAppa4WXsbGsXghwjwNoQ2mlRX4zTcFtUpQaEM+S0wijNnl2KyoESnvpt+1
	 YEqI9IMn3l5nq6kRjXWuSD+ipqGJisiUAvRUIR0W/+vWTJa7Tq5/fFdsRHjAv4mhkX
	 yuXEG1Pe+wbQg==
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,  Gulam Mohamed
 <gulam.mohamed@oracle.com>,  target-devel@vger.kernel.org,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH scsi-fixes] scsi: target: core: Bound identifying
 information to Data-In length
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261213023410.86818-1-bugs@stellman-greene.com>
Message-ID: <yq1mrpqtmbz.fsf@mail.kernel.org>
References: <20261213023410.86818-1-bugs@stellman-greene.com>
Date: Sun, 27 Dec 2026 17:01:27 -0500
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


Andrew,

> spc_fill_pd_text_id_info() uses the CDB allocation length to determine
> how much data to copy, but the iSCSI expected transfer length can be
> shorter. This can cause memcpy() to write past cmd->data_length in the
> Data-In buffer. Limit the copy to cmd->data_length.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
