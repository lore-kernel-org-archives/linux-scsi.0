Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395321;
	b=J5yDMEwLj8exH9hHmebPP4KGwDuje4slohG8PKuJBfI3akyEc25KATeGPqkFNS6qc0MT
	 cBp/JGOMvXp2UH4sXlt/eU5JTG5a84VJ2j4yKih+fnQEOz47L8PynBsHvXSDXxxD1icsF
	 /US1ALJW+4SOrmjpC/l127IWXTiIx9SwLkQgLhtFhrANdXyHq9CSDMJnAHdep71+zP8u5
	 fdH75J3ZzdFUBRLzcaT4RpiIypxSSYlmNZcJw5qCRYSXESBtiJeURv9tcdA0410R4H3S0
	 5OOc0nBjy0LNYpib3IVjOLGdc+qifUBIesP3Mb9UPSjxnStdodsySrh0UTcXmnnQpow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395321;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j5b1YJ5M0wk88aIK/7j5CENsPv2J+HXtC9RXqMUjElE=;
	b=P85qovy8oQuYzIKhZoLAZb6C90jrTg6preOfagRWe9Dc46Q5H/SLGnKF8NKmubeLqXwf
	 kiVzlZk9iJa5qhdrHozV5xV9vo6tRlhvtGlKb/QAo6B6JCMlabvWV4tJPz3Pddq5T+MQ+
	 5PDwTuC0iSh2kmqYCCJZBB1uuATN+YH40iTbGRSw5gLwgRk0/PxUdtLbd/vajT2kZ2EP/
	 yugbSNnN3kS6oa7WLBNxsoG0OylMKyczsFv4THZXWcWxekcVYyod8wgy2gCIRWoVR4i55
	 OLSagRUnthDTC7QTC82ueuMdeSbs7H0cic5C2+1UEbxBycF55+uETcWSFvlzrR1Aw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys3drU0p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41550606A322;
	Fri,  4 Dec 2026 14:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys3drU0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A711F000C2;
	Fri,  4 Dec 2026 14:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395320;
	bh=j5b1YJ5M0wk88aIK/7j5CENsPv2J+HXtC9RXqMUjElE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ys3drU0pYr4+dihnjbcIRyx+jSkXWkOm6Dq0WuqNzDpvW4SgF/tQr0KY+OGCGUdBv
	 g9KxXs0pcTctYKlsfuDv/hVGCy0cg33G+9Ia9jqwtVo5HWBVwbARB7RoIRBJt9gNZi
	 7J+HHd9Sl8TjaOa23pR2hPFHAe0NwspZY5iws2NiwMh2w76NjFGQsOnQRbbW9SuDqI
	 9UfyT4n+/Tjpi0Syc9OIJHiYlmC79qG2oK0hDemABWMwx1h4/qBPb3AjI9TrXda2Xo
	 VG4K7SVuNuY8XSvDAgsuXLBe8sngqVcTUpMuSDGkciPMjp8pyepKFx6hbrOCsi1rZN
	 +APHgXMVvJNZA==
Date: Fri, 4 Dec 2026 08:41:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Stanley Jhu <chu.stanley@gmail.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	Bean Huo <beanhuo@micron.com>, Chunyan Zhang <zhang.lyra@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	Peter Wang <peter.wang@mediatek.com>, Frank Li <Frank.Li@nxp.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Pedro Sousa <pedrom.sousa@synopsys.com>, devicetree@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>,
	linux-rockchip@lists.infradead.org, eballetb@redhat.com,
	clizzi@redhat.com, Orson Zhai <orsonzhai@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Ajay Neeli <ajay.neeli@amd.com>, NXP S32 Linux Team <s32@nxp.com>,
	linux-arm-msm@vger.kernel.org, aruizrui@redhat.com,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	imx@lists.linux.dev, echanude@redhat.com,
	Can Guo <quic_cang@quicinc.com>,
	Asutosh Das <quic_asutoshd@quicinc.com>,
	linux-mediatek@lists.infradead.org, linux-scsi@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	"Martin K. Petersen" <mkp@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-samsung-soc@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Subject: Re: [PATCH v12 12/14] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Message-ID: <179639531781.3204317.13424141813347096987.robh@kernel.org>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
 <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>


On Fri, 04 Dec 2026 09:35:21 +0100, Larisa Grigore wrote:
> Document the UFS host controller on the NXP S32N79 SoC.
> 
> The controller has a single functional clock, "core", whose rate is set
> by the clock provider and is not scaled.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> ---
>  .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  | 55 ++++++++++++++++++++++
>  1 file changed, 55 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

