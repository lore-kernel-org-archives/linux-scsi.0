Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045283;
	b=spKYfgnHInO0Fb3eqkC2EbOLVcQ9ZnXJCd3wPKS9aA+DH9rAyGt/DGhfSC9GN6Yp5Ba7
	 otXrpyZnyDPHVs4skrpg5AFY+D2SphHK898bDhr6/GRut8c/Rf7trA5VkEo3/TdiGYvi4
	 gNUrl5Mt1a3RWg9+SttrEjD4A/ZvWnwmFaQUkla8ZpCEIN0VTXKhQ6g7SejQQo1hqIzSj
	 sUvQ/RyJbL/fJYMew1sNQvwojA5+hE4LtcoGNXOvu7vcBrFXyEz3wU9odA+3vRzFGvayl
	 1XoalLA/M5AgHrTWe4wdnPNqVdmxunRn8xeqLGPCXNleD8vsWegAc+ys4Xwfwh4a+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wiR8DqGP/gvn4Go2Frygx06eRfZeAeOzPbtYfH1i3P4=;
	b=wZhMPgK0ufggazFa5lqonI2dE2efl6XCeC3OIPXlY9VCjprk281Sxmkzj70iL0qojFzf
	 7R2T6KBz13U3tLHTyDmQWaw6sgcNeghRaD0A2TL4ljrfK5uE6HwadZxVfpClbS44bHvcQ
	 APomSWnA8dawgUPHczcf+rNwo9Efp9xMDVaQbQsx7J1piTdaiqwefb3tfFPiyYoz8pDue
	 06ulDYkgARzEXCAS6Fhfm01gPhEMKtTJ4ixpecsIQWlN/t/ELMkfZmYCxA3sbl04Zj1Ht
	 X9/GzolJvchuIwD9MLYv4b+OjLaEM2IEiRRqdSCRMPE+e3r9D4bXZ0tdJe+Tulz2pKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKq3cTfl;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983DC606A32C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983DC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKq3cTfl
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38644aedba1so17665131eec.0
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045283; x=1796650083; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wiR8DqGP/gvn4Go2Frygx06eRfZeAeOzPbtYfH1i3P4=;
        b=HKq3cTflogcY5dm0ynr0mY1Kz0h/sNyunWahp4tgw16gqz0yMwEuFAqz4mMT25p6mr
         /jNFGabjoqWwXpVdY1Y+9jJIrtM0B/1Ih9/j5wCuZk/pBkbLA+hRo2GFIRxDctzoM/JR
         vCYuaNdW7eBFa+rXZMGZSHMpjiffPrZigRaaczyNn4mCObN/xdyG7VTt65Mqu2JSuAco
         XGX1Pq8NGQL8VMv9uV3j5lM+iDSaNglukgV/0Z6B+249SnFwsf7jVIY/bUWD6yAlGsPQ
         GDXM3mmZ47XBz8ZmPtevjEei4ci8In0c617kZqshN0uul1jhuALk2iKHWSHy2hECqG3Z
         ECfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045283; x=1796650083;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wiR8DqGP/gvn4Go2Frygx06eRfZeAeOzPbtYfH1i3P4=;
        b=MpstEqMgY5pJeOeJW5OEu8hKfKuLdZL3IUx6WVqeokYshlMv+y0dbYhZ8LAoC1V+8G
         y8cRTHkvTCzuPEF8t0wVmZ5ePh9pRUZs2q30RnU814rCwqxo464xG7uRn5QcV+KAk4uO
         FY+fMJNdPyImQCbSkgzBcUk2PdfdgNOWhFCX4kwOmG79DLTOM64/j+RQFeCtO5tB4qoV
         X0pzZTJXB/j6fVIpsIhkD/3vm0diWG5JnUo2ZZvxjQXV8oGElda3qriuv6C5MsWIqx+g
         QT9hK3a7HY+7JH1WoXRKNv6pnXckve4K/dllx6cRwrM1lzCPsnGdRoy4PqLyOqffBiWJ
         JOTQ==
X-Forwarded-Encrypted: i=1; AL+hErHJu1N19IpFTiiDtKj3/8V6KIHAn6mkn8RQwnOip3oeMvib6uztAO551E5q5ZqhXayFteN+nvRIkxb+@vger.kernel.org
X-Gm-Message-State: APuU4Z/u5bg0EQT0y0DQO2R6Ec6TiAjr3jE5mzIGpcLLFy2S19t0m4Bn
	eVAucbWkFPF02NFtEYNEXABPcyXmAxs97c042+kPFb03x7KtPjAOd2G6
X-Gm-Gg: AZFdTZcR5j2n9XV4Wj8Q2wGCNVqq9flZrgWELEqCVo0jEZxbbiOdr7T2LI2EIXNmteh
	36FGwEBeF7x/2qmfgru/WUWJVY2BeqeVHQw26yOzj3qT31+FvKxTggf6EorELwCYCEhJIPRx3Ol
	mVlY6cMPvgIVSp/2CVj0BP49enVGwD261ZJz5fwaLlaGthjX7TYSM0JSRk2G20RyYl0tws8ST6Z
	IsV+RMj+zjkQyJAWkmimPnzhPz/l+UAkb97u2LUfl20Dl6vlrNBftVHzX/qdeXQnLsShyWBp9XV
	pRH6UkZNezrbszvd6HbJIsJjTUYjEtCR0LH1/5hvU39UdPJPqIeKn07Qe/P5pUG1PnIgWzTs9gw
	BXL0G9wRQaxF/MSNj0wgDfVVzXIt88lxiyMqrRLJ001gC8BVVbKsW6RLcq8Y0/AAFQkvAnWFrsR
	88TtHJXzs5pZUQYJvAzJC6PgFTYgfvRzsxkS4fE/w0PQTx6hpvPY44+nH8jOQT/GBtdcOSBHLne
	e9MVQtmlYkf9Dv58fT+d3aOPzZv8sK9w5XqIKgeMyXzqbYBfNELVX4AHZch1J68QGFMP//NyTlg
	SzlBKjibAwPar/+gL+aB013+IwHpYrBIzv3TAytQdw1iEdSJnzV5puAxbHdIA5csWX3LzVCnVgG
	v7p7P/y3JZ4O5NlDY2BskT6C9kg==
X-Received: by 2002:a05:7301:f02:b0:378:7434:a526 with SMTP id 5a478bee46e88-3856f8519d9mr32616498eec.14.1796045282568;
        Mon, 30 Nov 2026 05:28:02 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm67187812eec.18.2026.11.30.05.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:28:02 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Bart Van Assche <bvanassche@acm.org>, Martin K. Petersen <mkp@kernel.org>,
 James E.J. Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stanley Jhu <stanleyjhu@google.com>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] scsi: ufs: core: disable exception work before removing hwmon
Date: Mon, 30 Nov 2026 21:27:57 +0800
Message-ID: <179604527753.2078146.17078942026387111471@gmail.com>
In-Reply-To: <da3cf284-a0af-4dd0-a320-1fe259a39225@acm.org>
References: <20261126111400.2828356-1-shunsheng1218@gmail.com>
 <20261127072503.3922964-1-shunsheng1218@gmail.com>
 <da3cf284-a0af-4dd0-a320-1fe259a39225@acm.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Bart,

Thanks to both you and Bean for the reviews.

You're right -- e88e2d32200a only added ufs_hwmon_probe()/remove(), and
322c4b29ee1f is what actually wired ufs_hwmon_notify_event() into
eeh_work (with the broader missing eeh_work teardown going back to
66ec6d59407b).  Since the changelog focuses on the hwmon UAF,
322c4b29ee1f is the right Fixes tag.

Martin, would you mind updating the Fixes tag to:

  Fixes: 322c4b29ee1f ("scsi: ufs: core: Add temperature notification exception handling")

when applying, or would you prefer a v3 with that and the Reviewed-by
tags?

Thanks,
Yaohan
