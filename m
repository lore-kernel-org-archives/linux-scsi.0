Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458837;
	b=iBfMmpc+c872TnYdpKH6twb3Ld67ODr86YxaISQKhl+rP4wPZh/ssqxLlIyut3aqF2eJ
	 eU8jlV5fPQYtUaRPGssbU5UNrOLtUm4aQDHl72Sr/6bUeIjroAQNe7iBXpgv4ch0bLkvc
	 xzMkCbqtKAHx6vY6wBroo577bDUl9h+qLzaO3SHFo75RVuEn1Fzj5z6VQCmRdGPp7fLPH
	 WJfrgJ3hGLlYGxgIPYwBk3DWbUvKQoB28zrAFII/v6wj96JOouDCzZ1DcxJ1kB9CzU9q2
	 DZflZwtUm1zQG4QgUNh2Zsxp9wZKa70RX5ciPOhyRPJ7XSQRUFGB9yjcJEbzyNhNzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
	b=dfhotMmsbm+vPHxHJ2XRXfr2LghN2mpPA6hFptrM2pHMpQ5Rw8LZ5yLSC2lM3FN4hPPW
	 sAEj483al5c4icuflbVoNQVEw/G/Wa4fKQrijCfmSg0UqzG4nnsiM9WUMKnhp9MpYw9LW
	 30UgZSM/AYV+9yiBEtI4EETNJ3rRQ/a/wTJkl6sd/LbKjb0XfKyi5ISa9ZKOcSR5RlfH7
	 VdFHniYAoMOgo/uvO7gmCJWKxJJfutZj6v/5LIWs5GwmJGkefNxUZ+Z9XXg4u+j8Em9ZV
	 BSec/+wQoUiFYTSJn6MEyrKRqWhooFPZRCzWM5nxNGdH7V7Sv6Lnv+2j9UVyQAqNXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8NevrI9;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D39606A32F
	for <linux-scsi@vger.kernel.org>; Sat,  5 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8NevrI9
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso2166733eec.0
        for <linux-scsi@vger.kernel.org>; Sat, 05 Dec 2026 00:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458836; x=1797063636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
        b=u8NevrI9tg/5DBe2CFQPCGFl36HT3oiSEL/Dm6HkKjSk9tPhw377OrelF2LknVGgJk
         0xzDgJrMXebzgox+/DRJbZxm9cmFyCzb3Ie9yddWTmtVABmzTB5r0pXseTh/PKQ1lz89
         ZgQBfNXjACetCDjsFy3NW5pvnTWF2J6hFWb9eXq+GJRDjjUHmcm6GBt1ePSM5WfaS0F2
         gjVnLcJHqOOt92zKhfQ2UBhAI1+ZVSWrrCJRecMyAQqNDJYVgfuWWhHFqfnoaixfHDYW
         HFOyNtzBpqUNkA0PdcBP8ku/39P0Q5rgitIYyH3E/etRbocdiTEAp8/GeDF5JY9IFh+m
         C4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458836; x=1797063636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
        b=mRWNyqprdgyCPlWJhn6XuMo/4A/lmh0qb8xFJ0+yDAbG9eokE2ZtaHMKum/ZfFrqgN
         Mez/15oMuiW2OSCzYXY+pVY06q5N0PvHOAhRxiCMeXy+pgj1dhw2tcOOMtOxN5fVeDab
         hNJSM7qv6YJzjo8I6N+WvrOq7LnX7SZ6aSQUNJupSFSWZUNYVDIu3nFIRqItsdM3rHqK
         yVGko4ozrbp3k4+gh0h72IgHcvn+ZRYcl0pv/qPs77g8QnyhSHR7/Zjh6S2eNldhKR/I
         U16QnLMJ6cvFVEMzWyEJCXfNBOvG45V4ozcXpzi014c5inryZE+jIIriMaRlG0YKr2hX
         KMlg==
X-Forwarded-Encrypted: i=1; AL+hErGYJQMxRLdC6rhv6wInW2+GsQg3J9a78BBc8ZCxxIgPzLDytzLWmlllbSa+LIRLLtg3erpIB5a7h6M8@vger.kernel.org
X-Gm-Message-State: AB4q+uE9C2qvqKoI7PRoM/lh2QLywhvkYUFLY1IBN2348c9ehcQCXjBm
	XqNidiq1JELKMpA92RUgYIOpF/lX4hlxhXt25wOsMc0bXACOkIN9daifixjpke3N
X-Gm-Gg: AZFdTZeK4gmcLnhhw5RfjCPBHOJOj56hF28psUxDpArSeKtH2acqpvAXuoMzh70kZOz
	n5Np9h1oDgNCIx+jrxwJuQctrGpGeIqWbV7uKHzZGFmCZXRH7KbPVr13dAVF1ioZZcQS2HkDslS
	gBCTV22x89w/K0Hu0+oJCkyk/qRMa6Y8m59UR+d/emi4u6CAgfbYqY5IdalJxm3FGJtdjwL5Qlt
	48mZzjCweBySfeAObUNJCg8r3JQfPv9saFy+pD+AEsOP1+BM5NMBwpEQToZWGLLKiE6n1XkaHzv
	YZ1F6QQIlqBifsldd7+C3W4NcZ+3+cyGiTjl41f4e2ZbaO9cYvvascKlbMlQR7fEUS9VuaWBQQf
	rD8hYg3GPcVWlm9rudAkCeyNpsBAau97IqAD9CROv588yeXt07V0J+uQ62pre2pP2Op+CB/tuEt
	oyhGs8CkbYXluOg1N2t+4FuVf4+pd9kkm6WJB84nIChwGB7JG8df1vvY53Q8odMCb0trCPPjqpE
	EnTI+N93Ie0Kya1OkmWwJcp2wr4Kg5CN7KBGmskrU4X632jXEC3CqENFWd8Kf3qhEB95DZ/3AcY
	bZRQ1fAmiX83rGbWC72Bfz9BX0XhCdbQzWGryHXCN8ljHTYZoelBnZY1RlYZqNfCpOU=
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr4531060eec.41.1796458836403;
        Sat, 05 Dec 2026 00:20:36 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm15143302eec.29.2026.12.05.00.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:36 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/9] scsi: csiostor: hold hw lock when issuing port stats mailbox command
Date: Sat,  5 Dec 2026 00:20:33 -0800
Message-Id: <20261205082033.2596708-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251143@kernel.org>
References: <20261205063229.2518424-1-praneethb2002@gmail.com> <20261205063229.2518424-7-praneethb2002@gmail.com> <sashiko-outbox-251143@kernel.org>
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

On Sat, 05 Dec 2026 06:47:04 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can holding hw->lock with interrupts disabled across csio_mb_issue() stall
> adapter I/O and trigger hardlockups?
>
> With cbfn NULL and CSIO_MB_DEFAULT_TMO (10 seconds), csio_mb_issue()
> unconditionally runs mdelay(5) before its first status read and polls up
> to 10 seconds.

Right. A synchronous csio_mb_issue() polls with mdelay() for up to the
timeout, so it must not run under hw->lock with interrupts off. And as
the other comment says, some reset and configuration paths issue
mailbox commands without hw->lock, so the changelog claim was wrong as
well.

Please drop this patch. Fixing it properly needs the stats request to
wait for the mailbox outside the lock, as suggested. I will drop it
from v2 of the series.
