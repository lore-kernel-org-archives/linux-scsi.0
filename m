Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426634;
	b=egTRJcjlqBmN5vRX221ft4JCC0xtJJQvfPAastkZ3C7pvHyYSSLCcoD3iSct2t+ilrqM
	 8KPLY8qSLlmkVOHbInnnYoIBbor7UIRSqW3+U0sna1zF7Z/BaociyaimF5ITS+YNdh0RW
	 k8+2clHGfTW0bfaNqFr7AwCZWiMxs5ofXvDnUIktikukekxMyJKzT4ToQm4CvhUzoh0NF
	 tK/4MB86iLFwCyk0Y8umsPwM10Yo8f7emzxXaQ5dniFNpBLhVjcn/J4IdldtohifA9E6b
	 B979q7nWFwQaAgBOAYtYZ4O6tc3H4Q4FxvASbHeDkhgEhd7oSOQoVLKpGl9wS+SdyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o1jjEEOtl78EqRPDbih1PMGFjc2FI8q9ubrOEImfHP4=;
	b=i2gbx/GD0rNfIbR0SWmBAo+kMns7EJIiy9b4z2eRA0kYb/TGpaIaS6ngdpSbiLGGr733
	 SyOi3XlKWUuObIFldjxiUmYRfLNqGvqXdfd0uXGGdM9ptCr2EM5tgOHlNU78EAvUNGd/i
	 DMW2pRp8Uf0y4Os6X43z8IDNJqQLI1vi55Szhpt1iUDowI0+MAptzfJ/ycLIoQJHWsLIR
	 2DFC9FH945LzUUVvzu56w04LZL/aIE/j9vT0f0qBQmI8CZI3LliDuL9puIQjZrjilP+Xu
	 9EPCgK2oDqAdLa7wDbSlRU6HiwfDqd42OY/KzfKULXxp83cEHoMaJQ6N+rO2lzaNI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDGZL6xI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B03606A6B5
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 02:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDGZL6xI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7D91F000DA;
	Mon, 28 Dec 2026 02:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426634;
	bh=o1jjEEOtl78EqRPDbih1PMGFjc2FI8q9ubrOEImfHP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDGZL6xIoyi1M8fJNLiax+x0BRFUOf40/2ICFwkJt+Y6khzIXdB4s8n+l4ab+dbwT
	 chJsam6XpaLNPyjU9C0VfvtVU3xOWBgiiYarHvUPSOrPAREBPKhhH6sF3bRSwis1Dn
	 y0ZfjrB1QxbK31+iSfzkgdmxFslfK+Yy+KgSMYYNxwZWlj/2HH9lnlITxmOCakA7aV
	 tE3L8YAFGcWqMf1DPDZtYWsNJ4TXfBDIcfSVTmTQ6ZP2UjWh9IKh0kvSmIL2kuDG13
	 x9NhhpSLsEWkuYNtNp1ifaHNsKxFDpv3xTTdk00WJ+OuxQKBTgXV/tjuCwIRnjBm0d
	 GYibreUQzwvHQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Tyrel Datwyler <tyreld@linux.ibm.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Raman Singh <raman13@linux.ibm.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] scsi: ibmvfc: restrict trace attribute to root
Date: Sun, 27 Dec 2026 21:56:48 -0500
Message-ID: <179788642734.1776527.2588026560017164728.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209114744.281053-1-raman13@linux.ibm.com>
References: <20261209114744.281053-1-raman13@linux.ibm.com>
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

On Wed, 09 Dec 2026 17:17:44 +0530, Raman Singh wrote:

> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.
> 
> Each entry in the buffer is a struct ibmvfc_trace_entry, and the first
> member at offset 0 is the raw struct ibmvfc_event *evt pointer. Reading
> the file therefore hands unprivileged users 64-bit kernel virtual
> addresses. Disclosing these addresses weakens KASLR and makes other
> kernel exploits easier.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ibmvfc: restrict trace attribute to root
      https://git.kernel.org/mkp/scsi/c/5c1f4bd525a2

-- 
Martin K. Petersen
