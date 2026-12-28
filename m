Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426616;
	b=10IpfRxUVedh+kxAuJBprntgQ+oKKHk6zH0A8RBbcZZ4enHRapWv6z0s0xyX6Gs0eyUU
	 gDzjVdg3NRsIkOo6iI3K88FO1/IyssedNE3E9kpnVJ+d8L70NYeRKHQlKh893KlH2WSeg
	 WaPp/vl7dTb2q0O5IiOUJRJdrnqn5qoWgP/KKavkoaAKUw3KXgt/qNmXNk81vNDFE8Q/w
	 8ZEjRkysjq2R8e9F5Hh0e6722bAduscJZVMgJ6SPl51p8KBAYw9LG96Xfaa4BSxPRD4wD
	 P4DQYrjqtqn4rch+4QndGi785tBzDTOPUV8l/uamg4tRrSrF2aBWK/LEihAH6H5h+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bjBbdRJ6oln3l2kCyP7NWjv2xFooi5x0ZjDLbiQeeTk=;
	b=hy9oqW+3juEGcb6IlmLSVD8h07j77NWxfcdQ5u5BvhS/qyeEDU40PbYPN6pVLg87xGZ/
	 1U2WSYd29I0H7RDkYl0neAFR97EGaU961y7Yalg3xp5qWv5oo49DWUY0UZMxwnkzC9SM/
	 VfIEYBzhqcNNKo5pHFIS1GBYvzJl039oW186nzARFG2d4Ocs+Do1oyTCIeUCPLDpEZLmp
	 Dd/x5QLhbCwUHFQy32kV405xPs3Vaa8cu+TdSxNHda9WdhgqO71cwJHumTH7nmawIi430
	 sIV+BV4Zsf+NXxmPJosVHDhmogUxWMr1DNMz+0DQtd0PRxX4tGRrPU2t2JSVRQI85NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecWCMzYS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8147A606A31F;
	Mon, 28 Dec 2026 02:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecWCMzYS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141501F000DA;
	Mon, 28 Dec 2026 02:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426616;
	bh=bjBbdRJ6oln3l2kCyP7NWjv2xFooi5x0ZjDLbiQeeTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ecWCMzYSWByr9xsZveCg1WoIJxU227FFcLW6xagdwNXvPycqBjcEtHjQJdSmoUfn0
	 +ZGHCrknRtZQCrTHeqtUvjqHf0avWqF6g/o1yeirPCDRWQpodWLcKRt4yxblQbXLFp
	 ceIdho+R8/NgU8cDGWArdbvEkvhd0GnE7PIDFyETunkPbQgmAbVByleaEs8Go41hnp
	 Ji12wdXWgtlq2ta0BIoON6KcqwVpdd7m5EFv7X6vQChOYX/x1BqRreCML2JOxTLW6m
	 NHAogElz9uOg9ZhTVTZkZ4cSBpPaXmCMWH9WCBTJQYhb1EPksmzpKpg6+SyTt8gP4D
	 jf0/Up9DDUiMQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Bart Van Assche <bvanassche@acm.org>,
	Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] scsi: core: Free the tag set after unregistering shost_dev
Date: Sun, 27 Dec 2026 21:56:34 -0500
Message-ID: <179788642756.1776527.412645004001548960.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
References: <20261204021549.30623-1-23159100078@stu.xidian.edu.cn>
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

On Fri, 04 Dec 2026 10:15:49 +0800, Shuo Qin wrote:

> scsi_remove_host() can free the tag set while host_busy is still
> readable through sysfs. show_host_busy() walks the tag set and can
> access the tag pointer array concurrently with its release.
> 
> Drop the host's tag-set reference after unregistering the host
> devices. Unregistering shost_dev removes host_busy and waits for
> active callbacks, so the tag set remains valid throughout each read.
> Keep the completion wait in scsi_remove_host() so that low-level
> drivers can release resources used by .exit_cmd_priv() after it returns.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: core: Free the tag set after unregistering shost_dev
      https://git.kernel.org/mkp/scsi/c/3ee1eaa8a28b

-- 
Martin K. Petersen
