Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303956;
	b=gconhyj8WyjBuGu4EfZP27auLM8+4Z+R26mC0OFyF/zj5ZWi0PGw1qjmdjkoNdRjHy5Z
	 moHdd3OP/u7G/8KRHrwmpC45g0n6xWsuDVMKhNDcHRUELThBfbvRS0N62V4j96GEebvZe
	 Qc7BEdaj/RhEXs5iiyd8uYE3aoj4aj8i9y51t/VkNx8ygCF6Merk5ZFW2NFljHy4Ou/lD
	 YdtUsmaGr6FStK3cfUaYT1ZH5Dc9glZVtlj1nocjprv2ylFxMydxMWwszi8nzamKKFBQz
	 fZ9Yl4B36x0YDp3KPzqk5Em/GO9gdt5VQFSYKWn43Ga0sHvfxNgOgE5GBiiSgoq2hQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303956;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=cDKw47ORvl5tcIPsmEJE0VbAsaxKRWCBQppiCq5+O+M=;
	b=CT4okyjyLy+2LObAFjXYNHja9UHfNMliJD2z4M3siiiXqvx7Hw2D2XV/7grBAujGRUq7
	 YKfmd4DJ2O/IyuGNxcrnxPMSs/iP6Dead7BRmXUhR51ltS/o64RUMqH1ti+ePdjwVM12M
	 w6nzO1QSGZ9DE0zaEv81/ccCLOcVzCN8ysDOKmrvPm4VSTeBjVrqNXAzXGT3tP7h5s5bF
	 qU3DEYCvcXYWm3TPjyKHucbCiGxrserGgjdB+1hSMRIX78RU1jhpan3j0WetXISJwk6w4
	 QxKgDjgcpNUlLnjz0OTAhEj1oUZja/9xRHgwpuSiWgVSBlLFJn6MLCDkS7ISV11JOlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDfa69NC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56744606A31D;
	Tue, 15 Dec 2026 03:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDfa69NC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7081F01564;
	Tue, 15 Dec 2026 03:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303956;
	bh=cDKw47ORvl5tcIPsmEJE0VbAsaxKRWCBQppiCq5+O+M=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=DDfa69NC51BQpjH7mcL3UGvOTxCxHGL4FcSm9R9824c49Tf1xff2MV1YHn7E+RVLU
	 rcqjFFdCl0yiSoPpJwxDDdZ6Dfs7rcSJmJS3SPEe7XU8wIZdKbj7SqQsNESop7l3OH
	 vtrUlu/MqPX6gjfkCsg2RzhwY8ddBlEA2yjoyXCuR0Xk+vkJT1kW/cqH85PqEboT8f
	 FOTcDDjTqHnMI/MbJ2jEvNChwhw9k3Rz746xxpkr0XCRhfrNt3UwHw2Af6VY/RF+AI
	 bF36XPruf21FwJ+pTOWogy7kiF4T1qRGCBaUcYib11SbwbYgkb2GuKA1zRnzrflQZD
	 ypwN+4GDBu4wQ==
To: Po-Wen Kao <powenkao@google.com>
Cc: linux-scsi@vger.kernel.org,  Konstantin Vyshetsky <vkon@google.com>,
  Randall Huang <huangrandall@google.com>,  Peter Wang
 <peter.wang@mediatek.com>,  stable@vger.kernel.org,  Alim Akhtar
 <alim.akhtar@samsung.com>,  Bart Van Assche <bvanassche@acm.org>,  Bean
 Huo <beanhuo@micron.com>,  Stanley Jhu <stanleyjhu@google.com>,  "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin K.
 Petersen" <mkp@kernel.org>,  vamshi gajjela <vamshigajjela@google.com>,
  Chanwoo Lee <cw9316.lee@samsung.com>,  Hyeoncheol Jeong
 <hyenc.jeong@samsung.com>,  Shawn Lin <shawn.lin@rock-chips.com>,  Stanley
 Chu <stanley.chu@mediatek.com>,  Can Guo <quic_cang@quicinc.com>,  "Bao D.
 Nguyen" <quic_nguyenb@quicinc.com>,  open list
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] scsi: ufs: core: Validate CQE_UCD_BA before
 completing CQE
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261209072155.24354-1-powenkao@google.com>
Message-ID: <yq133rz8cqk.fsf@mail.kernel.org>
References: <20261209072155.24354-1-powenkao@google.com>
Date: Mon, 14 Dec 2026 22:05:54 -0500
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


> In MCQ completion queue entries, command_desc_base_addr packs the UCD
> base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
