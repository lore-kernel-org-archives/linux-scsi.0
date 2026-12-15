Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308052;
	b=LsvaIuW/UDwNpTY5Y6Y7jMhXSNc5YV4WNu596aWG1HbfGm0bwmkND127f7NMpy+cZ6/W
	 K5F4GJPhMnUUD7e8CyKb9uUcphxfimyfzRA3L6lmrq6WQJLCF3R9p4z/NGGhdHbGNu4mJ
	 slmEzlo8EhluZupJMMWOAQGYITKEtJSSqmlP274p3mILoAayvZ/WD+rMrTUMSFFxJkRtw
	 jVk+SWZaY/ZpPmFjaBi1A79xlht34SLT6GKBPQLbFQcmuPRCJL4L1u0EhZIA99d19yLfc
	 5URzZQa7h/EfTUeATRW8tlbTi88EMFV7gKYPO9K5EWuUZOFzRwIIqhD5iPbsGz5XKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DGK3XlIXYBfUNARJujHVric8vcTbpLtkgVdfBIGig38=;
	b=s6ebAcBh3LU8ubWRGyVHjqul/AzKt8mZOSCkHzMxN8Q6ZNqdgFOy/ZZNyMPjQE48O/+N
	 54Cl8l2teCgpBMCceI9Fuj6aAbkTpeU5YrM3IBqsOncJp1UlJRHz0giQ3rcbWB0yL4KNh
	 c3QkXUZKABjGzJwWDDSscNlCrcgzjrGma6fl1KoUuyU5+SDUAU065u8S4x2TctR49TZd8
	 luptylVuEj94/9PMSUQ/DWigdzWXISVZL/UHdt7ApRgDc3vXdr1aP+Vndam2blPPwQhD5
	 fUEmJiynZAmN3lse43U5LWVe5CHjzsjnWnFvXHB2UvN/6EGb58Bfrox97/PWgTBIHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er1wzyYJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E42B606A327;
	Tue, 15 Dec 2026 04:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er1wzyYJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1624F1F01565;
	Tue, 15 Dec 2026 04:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308052;
	bh=DGK3XlIXYBfUNARJujHVric8vcTbpLtkgVdfBIGig38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Er1wzyYJ+ZPT+yt30++O+ftlVfabR0soZF1Tt+K7Lp+9LVuxvpBbEqqjU/eX9aUot
	 UYN9nuriCsRq0sk77ehOAid2xyRg5Mngn0nm/uwebX8gtLkGtyGbDsHZfKCGrrvJG6
	 0wP3kMj4JJJSg4m+iuXD42+qalJXZrCHFN+UxwWpexOFXnMpuzAuSI3voQmETIXwFm
	 7zollg4gHtp5I09TzDXZBsYhV9CavCHCjmD5zqON3ZtsZqSzbplShsb71LdaL5Ysq0
	 B+mkOD0Ga7+inyJVmbaL1p2DEAtDS/PzL1TQuHs3Pm8SpFTAW0/CQ8XxlvL/wcv7D9
	 JXepZGaxs9nvg==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: kashyap.desai@broadcom.com,
	sumit.saxena@broadcom.com,
	shivasharan.srikanteshwara@broadcom.com,
	chandrakanth.patil@broadcom.com,
	James.Bottomley@HansenPartnership.com,
	Tuo Li <islituo@gmail.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	megaraidlinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: megaraid_sas: Fix NULL pointer dereference in megasas_complete_cmd()
Date: Mon, 14 Dec 2026 23:13:51 -0500
Message-ID: <179730176515.1442515.6066358107107324779.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113162524.162899-1-islituo@gmail.com>
References: <20261113162524.162899-1-islituo@gmail.com>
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

On Sat, 14 Nov 2026 00:25:24 +0800, Tuo Li wrote:

> MFI_CMD_LD_READ and MFI_CMD_LD_WRITE commands can be submitted through the
> management ioctl interface, where cmd->sync_cmd is set and cmd->scmd is
> NULL.
> 
> However, these commands bypass the sync_cmd check in megasas_complete_cmd()
> due to their placement after the fallthrough statement. As a result, the
> completion handler may dereference cmd->scmd, leading to a NULL pointer
> dereference.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: megaraid_sas: Fix NULL pointer dereference in megasas_complete_cmd()
      https://git.kernel.org/mkp/scsi/c/6053fab82040

-- 
Martin K. Petersen
