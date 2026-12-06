Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534369;
	b=a/ZD0zQxNu11Rg5tJS/JideqFPfEfirxi729TCKRnN3GpKAa6oQy928//DyRbTumj9AK
	 4Bfqb8BVNdSo1+lqM61H2QPT+zJLafRD/Y/giBgwNW8Af/vLertuRJu+9JBYwsLTG41IF
	 CFxNBh1xcrGA58sl8tJwqOcqBOXreF0OgpzDQ2iD+mxlRuqkDqYreKl0U1WzAPD+KwaZ2
	 RJz6RAN1K+uQjmnGtWeXe38HzrMVMfEwjeHQigfMr1WAIOPY/w0cPDSFeKmclXUlk3PRf
	 0B2CtnX5omfqNtXnetwRLe10AY2A+NVitn4Q53tyE+UE7zihxJ55fJf1SYZf7/dQV8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FuBtGYNHaxqKkrhhkI3RJ/KZMuEtp4pzKVXHi1ehdg8=;
	b=W2hTeD24uCQYyLNUDPA0+rZfLONB3UkQg8TfTZxmV+8pJFNkR2M5cEs/9rHhRbH/d3Bz
	 onKFbtVDMV6P5qZfo24sCrqAUVoTxWFF5eBFcU1uqiE5BPeGPVZxvgwy4Uemp15MRYvzV
	 z69GycuPiKnD4HJzfUe/iTEROfuUNrFFAs/otm3iPtuyH3GxHa+AHBLFyyvmxLTolBJgA
	 YkEkeojTOhrT48Pr9W4s95DbRRqV07lFFXNVxcMhB2Cn80TWU2hdxh0IsKmD6XJvCFEiD
	 /7LXRPJsYPVpz5sxQxARxVzPl1wFK31CfIIfEDBESA/2A0/a8h9yy/bJ9jAe1LNKi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhI3tuAF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2817606A31F;
	Sun,  6 Dec 2026 05:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhI3tuAF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865191F0092B;
	Sun,  6 Dec 2026 05:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534369;
	bh=FuBtGYNHaxqKkrhhkI3RJ/KZMuEtp4pzKVXHi1ehdg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhI3tuAFQZXTUntim4AmNQvdOBx/T7JZA0cBMv8c3LiaRRe19dBX+ygRmQ8jSrZiF
	 V0Q0lKuqiom0uyazJjwqS8Klgrwwt0v1shN7vhWfqgaME6Ov/lU+DEJtkbag8mPZfQ
	 1IYiQpoyd6dCC+F+tfqyRGBIiGZStFcb77ibjsKfS+QiVKDWFSBfk4zn791C0MU2vv
	 wZcLlUwbsYJVE9DRSOJGczB9AsOWWoeqKxLqlM3TB6WIjVDScmxW82inRNmgQFU/DP
	 d7zfEj3ujPU1218+xygggfHSxiLWjgP2d2cQMi/i1H+6TeYRr+aWgTjDVlFkULhFz8
	 R0/pTB5Cwf/uw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	Hongyu Guo <guohongyu@cmss.chinamobile.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	stable@vger.kernel.org,
	13057616121@163.com
Subject: Re: [PATCH] scsi: leapraid: bound the phy index used to update card links
Date: Sun,  6 Dec 2026 00:19:19 -0500
Message-ID: <179653416738.1235537.17213133338941576492.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204062938.344219-1-guohongyu@cmss.chinamobile.com>
References: <20261204062938.344219-1-guohongyu@cmss.chinamobile.com>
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

On Fri, 04 Dec 2026 14:29:38 +0800, Hongyu Guo wrote:

> SAS device page 0 provides phy_num, which leapraid passes straight
> into leapraid_transport_update_links() as the index into
> topo_node->card_phy[]. That array holds phys_num entries from the
> IO-unit or expander page, and nothing compares the two. A controller
> that reports a larger phy_num in the device page than the parent
> topology node has makes the driver write past the card_phy[] array:
> attached_hdl and the fields filled by
> leapraid_transport_set_identify() land in unrelated slab memory.
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[1/1] scsi: leapraid: bound the phy index used to update card links
      https://git.kernel.org/mkp/scsi/c/d1bf643f0e7e

-- 
Martin K. Petersen
