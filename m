Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534375;
	b=deEWzmXyND4WP0cLv6Qubpxd17bHA2a6QACbuXtYXSWxWQ+D7eDJ08mRQfTpuNwW06QI
	 xATy+y8apoWqXqwcfjbfRPB1jOI5P5txmE33/V1MPp+Gwpm/i7gpeCY8C4km6u8WG/iob
	 7yEtbv7yGEilsevfK5vPICwdBTqjzp1b7gfmV8rDC5mKVZcBWvjKftNOBF+Tx7hTd3kn7
	 JTxJUKDfM+FThAV21J4nQXO1SfFr7k5ocdPg/7pqFp2/CySiMyxh46siNicxbhWO/chlJ
	 uK3JrRsbOINLcJVsSyI+rjWqKujHlCyMcF//cmNA5KlGCOWe2djA17jp58NR3E4bxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ym2Y3GOjwe/qh+ldyXrTu9akqMBY9tjE+DANxdYU6d0=;
	b=Nh3Gjv1VXg022HAhQUpsa6Rk1GKVUJRUaSHkX/TAW8lS0HaIpDLq2a/9QCwe916Qkiwb
	 fyl8QKzNIOISvXcGincYomV0L/scxazS1Yc5ZRm1yIxW1q5hOaQV3rq7Y1Y0c6SrI4Fui
	 yhqmGxxWE52sJTvcaeeBcW1nzyyTPiy1AuWGL1BY1EHhqiSS0jjKgtyuKMITszKWLisqD
	 gK00U659Tlvs7OpJ6INpGb+QUhv0xATU8IEXI84d5tXuBpC67KMhHM718BHxiutlW56pj
	 3Oo3n5Cbbc8+hAZiHQIqVI/EtC5RtEoyQpb2qMztLtEXMrKIaf9AFIN2IKlywnrCGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxCKwYEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D980606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 05:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxCKwYEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F201F00A12;
	Sun,  6 Dec 2026 05:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534375;
	bh=ym2Y3GOjwe/qh+ldyXrTu9akqMBY9tjE+DANxdYU6d0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JxCKwYEhlqyy9I3FogicTEtLuld3sGRqyO7e89EGJJ9vnGGGqLE5PtXoitZSoj/h3
	 p1TGttb2gjs5YKPs0zk1eiQR0Y48NIpZONRzfjIOYYwwYKQZnZn3Tu3uRtFKT9OMwr
	 LK+OuVC85CBf0rx4GmcLsluV/lD+GvC/O1CcXk8SW3OB70l3OxIgKko+dpBu1K3+2L
	 QNUBPHpMizwFq6d0SQ1u9Z8QcOIxr/fOWiDTtqR0j0CLDNbP3ivRk3C7mBViETLarU
	 jSwOH31kr4fX2ioFbXigGmAXSVnbsVRNtJh8DyDvLI6GpZKkQDrFxbpuCkonRbWpPn
	 lUnZW38BZR0XA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-scsi@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] scsi: core: SG_SCSI_RESET and runtime PM fixes
Date: Sun,  6 Dec 2026 00:19:24 -0500
Message-ID: <179653416734.1235537.4009728635447686987.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
References: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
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

On Wed, 02 Dec 2026 16:07:11 +0200, Vladimir Zapolskiy wrote:

> The changeset contains two independent fixes found during UFS stress
> testing:
> 
> 1) scsi: core: Clear cmd->flags of requests failed in scsi_queue_rq()
> 
> When scsi_queue_rq() fails a request, blk-mq completes it without
> scsi_end_request(), so cmd->flags was never cleared. The preserved
> SCMD_FAIL_IF_RECOVERING flag stayed set on the request. With a tag
> set shared by several LUNs, the next user of that request (e.g.
> an ext4 journal write to another LUN) was failed with BLK_STS_OFFLINE
> during error recovery instead of being requeued.
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[2/2] scsi: core: Resume the device before an SG_SCSI_RESET reset
      https://git.kernel.org/mkp/scsi/c/95bc0007c28c

-- 
Martin K. Petersen
