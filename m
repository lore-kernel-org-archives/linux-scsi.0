Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534373;
	b=HxTiKVI3oZ1G6e6J3GwAxfZiJoU7KmnB8dZ3kMQFA6822it5EmoyrIcrBXopE77FzBQG
	 JOIR5qh7M65nCJnuQ8oKHCUDtIGnraFJ5VH+r2Zfu1zLai0SgwjlS7ypySucPLqriGTP4
	 FlxVM5oRgNu+NT8B8CNJQVnCh+/y4i7WU/JgKjioGPj6+yvR49+lux7drpSxO4hG0oCNd
	 pHD68U/0Y+RQbN/+Dq0EYFOiRmp2nWvM7NtvIEMb0bJKyNdvYOJWT/skimzLRrFXPKyZL
	 uj9yTwH5E6NReG+hKkDelYhn1ROB5t+wKUNlPiRxg6Ixbfiw6tjmQTRpOXnfE00tvvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DqBlJGqWnGOMoL3QWuYSDQZuYLBLTvaLO6cx7EbEwY4=;
	b=Mm67iT3Bm5ODhzssrJnO7oan9jEC8DXkD5fimB4IPaf1V4I57Vuy8hjBTXutV4AGpxDP
	 S/Ys7lRtkEYlnhUh5Club1EuGIvgDBxQKHHmm072MYRxYZ4dF4ECCC2m8Rgiy83cLiyyl
	 VAz3ovnIQJ9CkyxBHkcb6YqfA2jK9++aSAvgBGqwHlnXq6U+Z6JVoZ44VP/GLdHklv2KB
	 Pab9eyVA/xRAPhRtYl4/13BvAVc5cLcF2w1S+gYzG5eSyF/WoAd0sQZdFkEHEWT4GVSxU
	 Sul/G7YvJ5u81wetkm/IansPaJNIXFZ68mNStXjcY6SDfTBL1QEYGcWBlzlRvto5Ceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cb0H/+3r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C4D606A335
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 05:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb0H/+3r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978A71F0093B;
	Sun,  6 Dec 2026 05:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534372;
	bh=DqBlJGqWnGOMoL3QWuYSDQZuYLBLTvaLO6cx7EbEwY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cb0H/+3rS8McY+XctnlBlE1GLnIL75p1m5wb5R9QE1S+/Z8PQUUdeSHRjIPY8m2Dm
	 riAh4zYQy6hEcqtkhq6R4iLX413VwCLRyRko94n2xuzie3hUsBu1qZeGPp3teogzvp
	 VOXncXlURNzz3YrXZe6RpJMa0cOBeIYhwoJ1TEWTrUVZRNBMxHAvJU060kLnxeOUNh
	 XsGTuD35/GSpGGCevM9iuCI3k43nGdRrwCQ1VoiztUS8ZcutY9dv7veQ1FNeb1CbWH
	 wFRGIJAHcmqlh3mkKuVbqbhSxLIbzS3dky54c0ad0A6Rt54UtXimTFdNnh5pYUWYo8
	 gV6/Xz3R/mMnw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Nilesh Javali <njavali@marvell.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	GR-FC-Storage-Upstream@marvell.com,
	emilne@redhat.com,
	jmeneghi@redhat.com,
	hare@suse.com,
	loberman@redhat.com
Subject: Re: [PATCH v2] scsi: qla2xxx: Take the port from ISP control/status
Date: Sun,  6 Dec 2026 00:19:22 -0500
Message-ID: <179653416736.1235537.2942668679090227940.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204050540.738413-1-njavali@marvell.com>
References: <20261204050540.738413-1-njavali@marvell.com>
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

On Fri, 04 Dec 2026 10:35:40 +0530, Nilesh Javali wrote:

> Hyper-V DDA forces PCI_INTERRUPT_PIN to 0 and every function to 0, so
> every port picked port 0 NVRAM; pci-hyperv clears the pin at any width.
> 
> Read physical port from passed-through ctrl_status after iospace_config:
> 27/28/29 use bits 15:12; 25xx and other FWI2 use bit 15. Skip the read
> when ctrl_status is ISP_REG_DISCONNECT (0xffffffff). Override port_no
> from csr when INTx pin is 0; vfio multi-function and ISP8031 FCoE use
> csr for NVRAM while bare metal keeps the valid pin path from
> set_isp_flags(). port_no_from_csrx updates port_no only; portnum stays
> PCI_FUNC() from probe for QLA83xx IDC. Port csr probe logs use 0x019a/0x019b.
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[1/1] scsi: qla2xxx: Take the port from ISP control/status
      https://git.kernel.org/mkp/scsi/c/71aad41ffe4e

-- 
Martin K. Petersen
