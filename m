Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308055;
	b=e96tgkYlom2dnnjbin8lUrc6PNrnfPsayEOIzN9SeYLDArYPkclvcSAhfOGra9rUs49N
	 Oq002W289Tfcz3TIJGu7+lzvop8AZwF5MBmDzjJ1sJVGW+SmHjVezaVo7c2MiU8IcgazX
	 ym+V0Oa3rukqiMinQeqn+QvSnEAYTMvGQ38oycm1r8f/PST5R1oD1ORdSdsPgOs4StHeW
	 grMx7trxKAMzPXHgyPjPHe1UDHoyAEheVRch3afTHvQc7COAe4T0Uch7weVtWjVZMUI1r
	 nOg0Qz7+gIFaF+eabtnTvhpEAiRhLky/nzwkiGvZUP6jgo2/MCfa+uXS6mD6CM1yFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CsMb5djk8pAoyJTxlZMUBQL4pEB78lCskW+AEXlDZKo=;
	b=UR/kf/rUglsMvSO1jksQZcpOALkaVpyePhCWmK/2fX54//Z1QsO2DvCNfOk4gcTyzGz2
	 4pfZ7AVvC1YkqN6Pvglt+ikn8004F8cnOWwwtB+mYc2iZUMQp8QyUn4bHDd1ZudUSShnH
	 /wJIfIXnrkwhjIbqFxkt5vDUep7zW/EpPFLfL6f9jyaptvV4C8ECP4NAO3yflmvBGccNh
	 8MNFPYw14UAO2Ak8iZSnkM2b+kOI0O9AjxeTx2hCMl/XgQDsiTHmjXKCXNxa2U8B6OPFb
	 fHhJpjLAvsEW4WRas3gus4/YlFC6jvTZEKp6VClDHnRSo2DJgESZA2+/rqB9+UCYx/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEnHPhHe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13921606A33A;
	Tue, 15 Dec 2026 04:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEnHPhHe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892741F00936;
	Tue, 15 Dec 2026 04:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308054;
	bh=CsMb5djk8pAoyJTxlZMUBQL4pEB78lCskW+AEXlDZKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AEnHPhHe+XFCErgYxU7q9YeQM7uImYxzkzJC8Nxr01MFGGqVX5BjFMKj7lAjVEB3q
	 YM1DBmI64pbWoIcdhC6+4a4sczVOQsCGVMqB7dcbS6o1pAjasRsKHxZHZ014sf8gvO
	 bomAmeU5RMR9dElrKvKlKbNixBLu3zeYv0zdl/N5nW4Jy33ID7u2kH6UHkrPGREHyC
	 SY0BmKDgmU0i6IlyDU68XE9o8VsYyrkg8yR0audm3JqdMJ+TBIpGQnA6qqnkTPrdjc
	 uXWw9btZ9mg1eyU8CfAPlrEsHVLMurYnv+HP3OdZa1sW0/zka6M8BFIz7j4zNYVsFz
	 B/5KSiQ3wzAFA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	Nayeon Kim <nayeoni.kim@samsung.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Bean Huo <beanhuo@micron.com>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-kernel@vger.kernel.org,
	Stanley Jhu <stanleyjhu@google.com>
Subject: Re: [PATCH] scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure
Date: Mon, 14 Dec 2026 23:13:53 -0500
Message-ID: <179730176499.1442515.11195778113813627907.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-b4-ufs-3-rpmb-errno-v1-1-65b54643ca21@samsung.com>
References: <20261124-b4-ufs-3-rpmb-errno-v1-1-65b54643ca21@samsung.com>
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

On Tue, 24 Nov 2026 13:52:01 +0900, Nayeon Kim wrote:

> rpmb_route_frames() is documented to return a negative errno on
> failure, but ufs_sec_submit() returns the value of scsi_execute_cmd()
> as is. When a SECURITY PROTOCOL IN/OUT command fails, that value is a
> positive SCSI result such as SAM_STAT_CHECK_CONDITION or
> DID_ERROR << 16. ufs_rpmb_route_frames() passes it up and logs it as
> "ret=%d". Since scsi_execute_cmd() sets RQF_QUIET, the sense data is
> not logged anywhere.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure
      https://git.kernel.org/mkp/scsi/c/8bcfd8f64734

-- 
Martin K. Petersen
