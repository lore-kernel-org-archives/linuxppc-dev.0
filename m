Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44353606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxMgYG2s
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqsnf56Yrz3blv;
	Fri, 18 Dec 2026 00:58:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797515910;
	cv=none; b=bbqLLFIvcj13r9IH/v1hEw5VEfuuo89q2VXu6llc/oN60XDDwLPlUF39rXBf9JZQ2zUO6VmbXq0nrh3ZsDGJt/ytaqJBpmgwk5CUjuAMJrV49nxn4fkjJoy9eOHxngjdIRMQj8QHutOvjX4Su4pasZJo6KKuWKS62RK2Yd4lOfhP9AaEZen+461Ckaw8O39iDQ3IEKpSaq4QinLkJhyojZAcM5J1MC1MNUI7Z8rkVI/sGT+T1al9XCMTZMeylwP1gck4I+/JqPoT861DaXXOVzsZ+U8INlibtlwgNc9D60hJTjRY8IC9aKxi7wfEZyeRQ8TeX70BiQPmWj9Xu0pmqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797515910; c=relaxed/relaxed;
	bh=iqehyZmBtmEzmeN0413dRVBgpFPPCmLUMNWneDq6Z+0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=NrIZlQzB+7jdsPBVKwHPh/rAf3c8JEk+9h8JlrQMRkECAk3W/hlSI79SBBEribwt0PgI89ZSkzBZ25U626XhZBhI1qlE+4y9QxvDV5T8GStllEes9cE1CHrJjM4AqDmOHi0V/A4D0PNxpS+zWCsF193+O7mboZ/gI1c2euuUp027eRc8GOZvlwJ3P/IyEDaWvPmMo91aIe3wfNkJQtPuCoHYHs0wWqfNB0gaJD7EeVKaRu2tAVvi8sDJSLFviI5+IihPOyjxJBXOH9TFNfHqDnZzqWUD3h8aOZx4ADW1yrzZG9WZ89GJXgl5u0jx0QWatZP5k+xDJnkvi03hyI44FQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxMgYG2s; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=srs0=8p9j=ke=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxMgYG2s;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=srs0=8p9j=ke=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqsnd5H97z3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 00:58:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E88F86252C;
	Thu, 17 Dec 2026 13:58:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E3B1F00936;
	Thu, 17 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515905;
	bh=iqehyZmBtmEzmeN0413dRVBgpFPPCmLUMNWneDq6Z+0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dxMgYG2s1pJCEf5W/CuLN6Wzcd5afbwyiyyrKb0uJl0D8pemQuuoViaetLiLpzldI
	 /uPq1QKWYN7K31fuXx4hZwn6AvE0sk3wv+z8sHwZ07PokEShwjRhrq3W4FCwNEtnnB
	 yEpUyoRYPPMhh4OHW1aXdpzmaHUROl1hOcxRn5tsvepyR4C6WxvV0Ba7UI1LyH5HXI
	 c+c7R6UZLAHBkYuNgi+CgUmi5TZLbn8Gsak5iW7VNVwh8II60+7AXDN9fnyADmxRbB
	 Pk/M4DNwwkfr1ZFh81bB0GQUCzVNolsZ5FxBi75oB2DPTQl98t+HDkAlXG8TwOvE62
	 ZvbLufgHh8cxw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Ajit Khaparde <ajit.khaparde@broadcom.com>, Allen Hubbe <allenbh@gmail.com>, 
 Alyssa Rosenzweig <alyssa@rosenzweig.io>, 
 Andy Gospodarek <andrew.gospodarek@broadcom.com>, 
 Arnd Bergmann <arnd@arndb.de>, Bjorn Helgaas <bhelgaas@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Dexuan Cui <decui@microsoft.com>, 
 Frank Li <Frank.Li@kernel.org>, 
 Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, 
 Honghui Zhang <honghui.zhang@mediatek.com>, imx@lists.linux.dev, 
 Jake Oshins <jakeo@microsoft.com>, 
 Jeff Barnes <jeffbarnes@linux.microsoft.com>, 
 Jingoo Han <jingoohan1@gmail.com>, Jon Derrick <jonathan.derrick@intel.com>, 
 Jon Mason <jdmason@kudzu.us>, Jonathan Derrick <jonathan.derrick@linux.dev>, 
 Keith Busch <kbusch@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
 Koichiro Den <den@valinux.co.jp>, Krzysztof Kozlowski <krzk@kernel.org>, 
 linux-hyperv@vger.kernel.org, linux-pci@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Marc Zyngier <maz@kernel.org>, Mark Kettenis <kettenis@openbsd.org>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Minghuan Lian <minghuan.Lian@nxp.com>, Mingkai Hu <mingkai.hu@nxp.com>, 
 Nirmal Patel <nirmal.patel@linux.intel.com>, ntb@lists.linux.dev, 
 Peter Geis <pgwipeout@gmail.com>, Rob Herring <robh@kernel.org>, 
 Roy Zang <roy.zang@nxp.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simon Xue <xxm@rock-chips.com>, 
 Sunil Muthuswamy <sunilmut@microsoft.com>, 
 Szymon Durawa <szymon.durawa@linux.intel.com>, 
 Van Tassell <Eric.VanTassell@amd.com>, Wei Huang <wei.huang2@amd.com>, 
 Wei Liu <wei.liu@kernel.org>, Ye Bin <yebin10@huawei.com>
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and
 bounds issues
Message-Id: <179751588800.107834.4784085495114646201.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:28:08 +0530
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 16:26:09 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series fixes twelve endpoint NTB/vNTB, chained-IRQ and domain
> teardown, MSI-X SRCU ordering, and bounds bugs across PCI core and
> controller drivers.
> 
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
> Cc: Allen Hubbe <allenbh@gmail.com>
> Cc: Alyssa Rosenzweig <alyssa@rosenzweig.io>
> Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Dave Jiang <dave.jiang@intel.com>
> Cc: Dexuan Cui <decui@microsoft.com>
> Cc: Frank Li <Frank.Li@kernel.org>
> Cc: Gustavo Pimentel <gustavo.pimentel@synopsys.com>
> Cc: Haiyang Zhang <haiyangz@microsoft.com>
> Cc: Heiko Stuebner <heiko@sntech.de>
> Cc: Honghui Zhang <honghui.zhang@mediatek.com>
> Cc: imx@lists.linux.dev
> Cc: Jake Oshins <jakeo@microsoft.com>
> Cc: Jeff Barnes <jeffbarnes@linux.microsoft.com>
> Cc: Jingoo Han <jingoohan1@gmail.com>
> Cc: Jon Derrick <jonathan.derrick@intel.com>
> Cc: Jon Mason <jdmason@kudzu.us>
> Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
> Cc: Keith Busch <kbusch@kernel.org>
> Cc: Kishon Vijay Abraham I <kishon@kernel.org>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Krzysztof Kozlowski <krzk@kernel.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-hyperv@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: linux-pci@vger.kernel.org
> Cc: linux-rockchip@lists.infradead.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Marc Zyngier <maz@kernel.org>
> Cc: Mark Kettenis <kettenis@openbsd.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Michael Kelley <mhklinux@outlook.com>
> Cc: Minghuan Lian <minghuan.Lian@nxp.com>
> Cc: Mingkai Hu <mingkai.hu@nxp.com>
> Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
> Cc: ntb@lists.linux.dev
> Cc: Peter Geis <pgwipeout@gmail.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Roy Zang <roy.zang@nxp.com>
> Cc: Ryder Lee <ryder.lee@mediatek.com>
> Cc: Sascha Hauer <s.hauer@pengutronix.de>
> Cc: Simon Xue <xxm@rock-chips.com>
> Cc: Sunil Muthuswamy <sunilmut@microsoft.com>
> Cc: Szymon Durawa <szymon.durawa@linux.intel.com>
> Cc: Van Tassell <Eric.VanTassell@amd.com>
> Cc: Wei Huang <wei.huang2@amd.com>
> Cc: Wei Liu <wei.liu@kernel.org>
> Cc: Ye Bin <yebin10@huawei.com>
> 
> [...]

Applied, thanks!

[02/12] PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad BAR allocation
        commit: 5389d5aca3a40d278e101b84ea9f59f86ddfc629
[04/12] PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or duplicate unbinds
        commit: 1f46854a35a93f0722c7f8937a4e92f0030b8539
[05/12] PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on error
        commit: e6d1f3449423ecf9d2e86f909754ff8bd35b1334
[08/12] PCI: dwc: Synchronise in-flight MSI handlers after clearing chained handlers
        commit: ea1523b95aef84076fcd674a6254cfa2626ba1fe
[10/12] PCI: apple: Remove MSI parent IRQ domain on probe failure or removal
        commit: 0ca5dc515c77d71b17c8e02cca8c4744e96ec444
[11/12] PCI: mediatek: Tear down port IRQs and domains on probe failure
        commit: 051f418924f472ff800425829889f63ad4fec694
[12/12] PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()
        commit: 73337f2518143ade25f94c63b4329fe2f1f31d45

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



