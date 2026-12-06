Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534371;
	b=chdPYPET3DHTyJLZ5BbA4wsn421ruhxky8I7n6G4J+uZS/1/OEzWd4x17FwSxNF2EhQj
	 Nm9AlUkN87MHlc1h0ou2VpkDmbUmZ98cqqEIx2gp5hnFcPtWby9KMD+h2QJzQH5HdqywB
	 jJHLpaWVzkwgNSO2ATyyqD8Rlf/qhpp2pjfHoXnzovptphOhnPRN+Apd7Bkaa1vfcyobu
	 IFwTp6FVnmclHyB2jbgoDVt6AixwkOM4uUdj2KzZH+TnVbJGuEGnciFkGRxZlj9QKw4kn
	 8VK8xAHeGpnTaKOjfUYsk8MHNu7erlmZNOJG1M6wMycBHpDbPnDJU5mjRDLhDwRMa5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zDPY19U0geAI7Sq2QA/MxReIEpPimhDVfT/yxZaW7Bg=;
	b=MZgEVHFjLsXjzbc/vo7Tu7/H1aaB/KcrOulbZ2qZcDhcASHm1uDgjgceR50A/rDNfTjN
	 xQr/28YtsIozw1ov+rUyfxrfYP+RKk0Y1rmeqzxzlEznOqDvxWYlnnVtZEaqdoFbomQUn
	 PAgDyMGt0wT8Ru/VJbgpUBM+MDRjcWnA08OTjzDNng4+80bAQF0D0jTc/qSImGdSaiRcj
	 Dbl1uezcrX+M0DAeZ9h+Jz6CBnKpfxxB/L5xLZra75KDHjDVp/5/bdJNuZ+No4q2y1naa
	 jRJbLAkHcR2jGjEvEmrylDDiiNDZaiTZQNkoxJ3KGt3po7rWYN7utKuozjPYAtfhhVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrWsNlyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985EF606A31F;
	Sun,  6 Dec 2026 05:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrWsNlyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13B01F00A07;
	Sun,  6 Dec 2026 05:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534371;
	bh=zDPY19U0geAI7Sq2QA/MxReIEpPimhDVfT/yxZaW7Bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrWsNlyo6XS9ldxj3dHi9x/LGZSeVUtH7c6PyZCBquzof8fFwEJNAqLMPmgLlqVt+
	 Zkl7yT2pznVmhqGkO4uJhbBXDmCXhpq2GiKANBf6cMvVofnDHnVeuWbu67yFRigh2C
	 M9fZrVVDjH+bxkaLuduNzlJ9rS9sNdcUNBR1JoPMLKPTvhHOxZVfh6DQww2m6/5+nO
	 Wi6alhgBgWUVeNggYn3phW6NQiaBXyEQHV/NwMnRSQtAl5ecKmN8I7csGVwHUKvin6
	 vCsKTgOk6OrVjdaDqa3AyDDaJuezHOVkAn1RLQbE9pFOb83qzVtgNGMaQnBFIAC/cW
	 LPmgQrJncZ/4g==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "Martin K. Petersen" <mkp@kernel.org>,
	Lukas Herbolt <lherbolt@redhat.com>
Cc: target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	michael.christie@oracle.com
Subject: Re: [PATCH] scsi: target: Keep Block Limits VPD page 64 bytes without atomic writes
Date: Sun,  6 Dec 2026 00:19:21 -0500
Message-ID: <179653416740.1235537.11222502811853484278.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204141731.1482104-1-lherbolt@redhat.com>
References: <20261204141731.1482104-1-lherbolt@redhat.com>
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

On Fri, 04 Dec 2026 15:17:31 +0100, Lukas Herbolt wrote:

> Commit 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
> changed the Block Limits VPD page (0xb0) length reported by LIO from
> 0x3c (64 bytes including the 4-byte header) to 40 (44 bytes total) when
> thin provisioning is enabled and the backend does not support atomic
> writes, which is always the case for fileio.
> 
> The SCSI disk driver only reads the thin provisioning fields of the
> Block Limits VPD page when the page is at least 64 bytes long (see
> sd_read_block_limits() in drivers/scsi/sd.c; this requirement dates
> back to the original "buffer[3] == 0x3c" check added in 2011).  With a
> 44-byte page the MAXIMUM UNMAP LBA COUNT, MAXIMUM UNMAP BLOCK
> DESCRIPTOR COUNT, OPTIMAL UNMAP GRANULARITY and MAXIMUM WRITE SAME
> LENGTH fields are ignored by the initiator and sdkp->max_ws_blocks and
> sdkp->max_unmap_blocks remain zero.
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[1/1] scsi: target: Keep Block Limits VPD page 64 bytes without atomic writes
      https://git.kernel.org/mkp/scsi/c/aa4c3f7f1c68

-- 
Martin K. Petersen
