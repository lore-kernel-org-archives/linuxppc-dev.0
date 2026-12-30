Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A069A606A68A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 15:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=HLjAVyDm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jztgd2fgrz2ySb;
	Thu, 31 Dec 2026 02:06:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798643165;
	cv=none; b=Lwiihg/QfbEtbVtpp1RrxcXYHkBAaQmnZ64y9ESpePg1aKvMXgYtJ2OdWidioMGrC0CNHOrwf3WhulEpIjCPa0xdW/Qx9e4bhSO/iZXsKmSa/HJ44n4C40MKWI5Qg8+Yp1D7gtbqZtHtI3D7GT1YTj+pRJWwH33uW/3ZfJswrS+FwcBValOq/51g4quJk9AOJazMrZp5fp5tVDrIr4pBxjPu+VIt0qQ8OZoM9y8z4aXEmJje1X/A2usUUG/Jvz8BqzdwjIAM2qZ0qznBoAe1IHRWv7QHvtwt/l/jv6bqICOpTHCBwLT3YZrwp14lAnhJr5sgrOvdwhmI7RymBRUXgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798643165; c=relaxed/relaxed;
	bh=evZDdHzncZTSxIdj7aT/Cq1h+Dv0jwz+QvNhBMbiGsU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Exc/LR/H/1ZjBJ9pJ+OpWkJVZ50YCHfIgcQIoiagDHDaLGfqjgeb+KeGrQSQgrmuyO7jc8hADpMPMWORRUfRsWKKAiWRf2w+0opyDO3/1lVuFfUtbl7zPe+9nTCnC3GFwsFfiF0+kYgWrus1ZJzn86wCxU7prwQ+w+2Xhdsf/1jrFmUn7TbtuJ6x19qibZNMFj+lmUBPFXrMNM6Y4E+DLV6Vyj1evva/IuyiALNAZisqaByGOkn+xtLnrxALuC7+QfkjKBAO2HPfP2OrbnUdYxpaT2235RlDGWVx+8DnzhNB24Q+UFrUhD1AIgJdN/kImbUAnXSwsAKWLSAsJIv3Xw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com; dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=HLjAVyDm; dkim-atps=neutral; spf=pass (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org) smtp.mailfrom=nabladev.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=HLjAVyDm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nabladev.com (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 513 seconds by postgrey-1.37 at boromir; Thu, 31 Dec 2026 02:06:02 AEDT
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jztgZ5Rspz2y1F
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 02:06:01 +1100 (AEDT)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DC9E210CD5E;
	Wed, 30 Dec 2026 15:57:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642646; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=evZDdHzncZTSxIdj7aT/Cq1h+Dv0jwz+QvNhBMbiGsU=;
	b=HLjAVyDmGLE/SvQH32KWCKPpwR6La+EfyjA2QJvIqtoNt3TlIMQ5uw1KLnoMELInplRxsk
	oJ4F44DMw6OOl0x8ReyIYuYuNcMEHYS1rzu+V20tTAquQT8E1/fOpv9+jUiK8U1aiYpPFG
	tRm6oPuVDUpokKPr25rqErnXioOBwP5hDib3j76wMtgaf9ZyxN/aZm7ETWAjaVIq2maD6T
	6c0jMlm6qx8WpE/+UStgLo2BK211/URB2hf63KDzKQxKDa6PURow8KXs5BzuttK8EgbCG+
	d0xm2gBpUmNqVdHxUwNfs4ZWSeBZR0F/VzmjeCLmpWD48JETXPT6pOsakIM9AQ==
From: Marek Vasut <marex@nabladev.com>
To: netdev@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com,
	Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [net-next,PATCH v2 3/3] enetc: Make eMDIO MDC rate configurable from DT
Date: Wed, 30 Dec 2026 15:57:01 +0100
Message-ID: <20261230145707.213850-3-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
References: <20261230145707.213850-1-marex@nabladev.com>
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
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current eMDIO MDC rate is hard-coded in the drivers which use the
eMDIO MDC, this is not flexible for various deployments of SoCs which
use the eMDIO interface, for example i.MX95 B0 MDC clock is currently
set to 644 kHz.

Introduce enetc_mdio_priv .mdc_div field which contains the divider
used for MDC clock and pass it around, including into functions which
configure the MDC clock. This way, drivers which use the eMDIO can set
the divider as needed. Introduce enetc_mdio_update_mdc_clk() function
which calculates the divider from optional upstream fallback clock and
optional clock-frequency DT property. The upstream clock ought to be
provided via DT clock phandle, but in case they are not, the code falls
back to upstream clock rate provided by the driver which instantiated
the eMDIO. In case the clock-frequency is not specified in DT, then the
default clock-frequency is 2.5 MHz according to 802.3 specification.

Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Clark Wang <xiaoning.wang@nxp.com>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>
Cc: UNGLinuxDriver@microchip.com
Cc: Vladimir Oltean <olteanv@gmail.com>
Cc: Wei Fang <wei.fang@nxp.com>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: netdev@vger.kernel.org
---
V2: - Pass fallback clock frequency around derived from variant of
      the device that instantiated the MDIO, except for the PCIe
      option which attempts to read the device revision registers
    - Handle netc_main.c
---
 drivers/net/dsa/netc/netc_main.c              |  2 +
 drivers/net/dsa/ocelot/felix_vsc9959.c        |  2 +
 .../net/ethernet/freescale/enetc/enetc_mdio.c | 47 ++++++++++++++++---
 .../ethernet/freescale/enetc/enetc_pci_mdio.c | 29 ++++++++++++
 .../freescale/enetc/enetc_pf_common.c         |  4 ++
 include/linux/fsl/enetc_mdio.h                |  5 ++
 6 files changed, 83 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1bc769ecf9324..5e064ed8b3f67 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -214,6 +214,8 @@ static int netc_port_create_emdio_bus(struct netc_port *np, int port,
 	snprintf(bus->id, MII_BUS_ID_SIZE, "%s-p%d-emdio",
 		 dev_name(dev), port);
 
+	enetc_mdio_update_mdc_clk(bus, 333333333);
+
 	err = of_mdiobus_register(bus, node);
 	if (err) {
 		dev_err_probe(dev, err, "Cannot register EMDIO bus\n");
diff --git a/drivers/net/dsa/ocelot/felix_vsc9959.c b/drivers/net/dsa/ocelot/felix_vsc9959.c
index 21f3c75b2e7b8..11fc646fc7ee6 100644
--- a/drivers/net/dsa/ocelot/felix_vsc9959.c
+++ b/drivers/net/dsa/ocelot/felix_vsc9959.c
@@ -1009,6 +1009,8 @@ static int vsc9959_mdio_bus_alloc(struct ocelot *ocelot)
 	mdio_priv->mdio_base = 0;
 	snprintf(bus->id, MII_BUS_ID_SIZE, "%s-imdio", dev_name(dev));
 
+	enetc_mdio_update_mdc_clk(bus, 400000000);
+
 	/* Needed in order to initialize the bus mutex lock */
 	rc = mdiobus_register(bus);
 	if (rc < 0) {
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_mdio.c b/drivers/net/ethernet/freescale/enetc/enetc_mdio.c
index 9268e2de1fd1d..939ef3536ec84 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_mdio.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_mdio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
 /* Copyright 2019 NXP */
 
+#include <linux/clk.h>
 #include <linux/fsl/enetc_mdio.h>
 #include <linux/mdio.h>
 #include <linux/of_mdio.h>
@@ -22,15 +23,17 @@
  /* external MDIO only - driven on neg MDC edge */
 #define MDIO_CFG_NEG		BIT(23)
 
-#define ENETC_EMDIO_CFG \
+#define ENETC_EMDIO_CFG(mdc_div) \
 	(MDIO_CFG_HOLD(2) | \
-	 MDIO_CFG_CLKDIV(258) | \
+	 MDIO_CFG_CLKDIV(mdc_div) | \
 	 MDIO_CFG_NEG)
 
 #define MDIO_CTL_DEV_ADDR(x)	((x) & 0x1f)
 #define MDIO_CTL_PORT_ADDR(x)	(((x) & 0x1f) << 5)
 #define MDIO_CTL_READ		BIT(15)
 
+#define ENETC_MDIO_DEFAULT_DIVIDER		258
+
 static inline u32 enetc_mdio_rd(struct enetc_mdio_priv *mdio_priv, int off)
 {
 	return enetc_port_rd_mdio(mdio_priv->hw, mdio_priv->mdio_base + off);
@@ -63,7 +66,7 @@ int enetc_mdio_write_c22(struct mii_bus *bus, int phy_id, int regnum,
 	u16 dev_addr;
 	int ret;
 
-	mdio_cfg = ENETC_EMDIO_CFG;
+	mdio_cfg = ENETC_EMDIO_CFG(mdio_priv->mdc_div);
 	dev_addr = regnum & 0x1f;
 	mdio_cfg &= ~MDIO_CFG_ENC45;
 
@@ -95,7 +98,7 @@ int enetc_mdio_write_c45(struct mii_bus *bus, int phy_id, int dev_addr,
 	u32 mdio_ctl, mdio_cfg;
 	int ret;
 
-	mdio_cfg = ENETC_EMDIO_CFG;
+	mdio_cfg = ENETC_EMDIO_CFG(mdio_priv->mdc_div);
 	mdio_cfg |= MDIO_CFG_ENC45;
 
 	enetc_mdio_wr(mdio_priv, ENETC_MDIO_CFG, mdio_cfg);
@@ -133,7 +136,7 @@ int enetc_mdio_read_c22(struct mii_bus *bus, int phy_id, int regnum)
 	u16 dev_addr, value;
 	int ret;
 
-	mdio_cfg = ENETC_EMDIO_CFG;
+	mdio_cfg = ENETC_EMDIO_CFG(mdio_priv->mdc_div);
 	dev_addr = regnum & 0x1f;
 	mdio_cfg &= ~MDIO_CFG_ENC45;
 
@@ -176,7 +179,7 @@ int enetc_mdio_read_c45(struct mii_bus *bus, int phy_id, int dev_addr,
 	u16 value;
 	int ret;
 
-	mdio_cfg = ENETC_EMDIO_CFG;
+	mdio_cfg = ENETC_EMDIO_CFG(mdio_priv->mdc_div);
 	mdio_cfg |= MDIO_CFG_ENC45;
 
 	enetc_mdio_wr(mdio_priv, ENETC_MDIO_CFG, mdio_cfg);
@@ -231,6 +234,38 @@ struct enetc_hw *enetc_hw_alloc(struct device *dev, void __iomem *port_regs)
 }
 EXPORT_SYMBOL_GPL(enetc_hw_alloc);
 
+void enetc_mdio_update_mdc_clk(struct mii_bus *bus, unsigned long src_rate)
+{
+	struct enetc_mdio_priv *mdio_priv = bus->priv;
+	struct device *dev = bus->parent;
+	struct clk *enet_clk;
+	unsigned long rate;
+	u32 mdc_freq;
+
+	mdio_priv->mdc_div = ENETC_MDIO_DEFAULT_DIVIDER;
+
+	if (device_property_read_u32(dev, "clock-frequency", &mdc_freq))
+		mdc_freq = 2500000;	/* Default to 2.5 MHz */
+
+	enet_clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(enet_clk)) {
+		dev_dbg(dev, "Input clock not specified, using fallback rate\n");
+		rate = src_rate;
+	} else {
+		rate = clk_get_rate(enet_clk);
+		if (rate == 0) {
+			dev_warn(dev, "Input clock zero, using fallback rate\n");
+			rate = src_rate;
+		}
+	}
+
+	if ((rate / mdc_freq) < 2)
+		dev_warn(dev, "Input clock too slow, using default divider\n");
+	else
+		mdio_priv->mdc_div = ((rate / mdc_freq) - 1) / 2;
+}
+EXPORT_SYMBOL_GPL(enetc_mdio_update_mdc_clk);
+
 /* Lock for MDIO access errata on LS1028A */
 DEFINE_RWLOCK(enetc_mdio_lock);
 EXPORT_SYMBOL_GPL(enetc_mdio_lock);
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_pci_mdio.c b/drivers/net/ethernet/freescale/enetc/enetc_pci_mdio.c
index 420f8dd0ace67..0e3061a8c7da0 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_pci_mdio.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_pci_mdio.c
@@ -13,9 +13,36 @@
 #define ENETC_MDIO_BUS_NAME	ENETC_MDIO_DEV_NAME " Bus"
 #define ENETC_MDIO_DRV_NAME	ENETC_MDIO_DEV_NAME " driver"
 
+/* The EMDIO PCI function of both NETC v1 (LS1028A) and NETC v4 has
+ * global register block at offset 0x10000 of BAR0, which is always
+ * covered by the BAR0 size (128 kiB).
+ */
+#define EMDIO_GLOBAL_OFFSET		0x10000
+#define EMDIO_GLOBAL_IPBRR0		0xbf8
+#define IPBRR0_IP_REV_MAJOR		GENMASK(15, 8)
+
 DEFINE_STATIC_KEY_FALSE(enetc_has_err050089);
 EXPORT_SYMBOL_GPL(enetc_has_err050089);
 
+static unsigned long enetc_emdio_get_fallback_src_rate(struct mii_bus *bus)
+{
+	struct enetc_mdio_priv *priv = bus->priv;
+	struct enetc_hw *hw = priv->hw;
+
+	int offset = EMDIO_GLOBAL_OFFSET + EMDIO_GLOBAL_IPBRR0;
+	u32 val = enetc_port_rd_mdio(hw, offset);
+	u32 maj = FIELD_GET(IPBRR0_IP_REV_MAJOR, val);
+
+	if (maj == 1)	/* LS1028A */
+		return 400000000;
+
+	if (maj == 4)	/* i.MX95 */
+		return 333333333;
+
+	dev_warn(bus->parent, "Unknown IP revision (IPBRR0=%x)\n", val);
+	return 400000000;
+}
+
 static void enetc_emdio_enable_err050089(struct pci_dev *pdev)
 {
 	if (pdev->vendor == PCI_VENDOR_ID_FREESCALE &&
@@ -106,6 +133,8 @@ static int enetc_pci_mdio_probe(struct pci_dev *pdev,
 
 	enetc_emdio_enable_err050089(pdev);
 
+	enetc_mdio_update_mdc_clk(bus, enetc_emdio_get_fallback_src_rate(bus));
+
 	err = of_mdiobus_register(bus, dev->of_node);
 	if (err)
 		goto err_mdiobus_reg;
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
index 2a88339d92f5e..6813a1c4c90e4 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
@@ -309,6 +309,8 @@ static int enetc_mdio_probe(struct enetc_pf *pf, struct device_node *np)
 
 	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
 
+	enetc_mdio_update_mdc_clk(bus, is_enetc_rev1(pf->si) ? 400000000 : 333333333);
+
 	err = of_mdiobus_register(bus, np);
 	if (err)
 		return dev_err_probe(dev, err, "cannot register MDIO bus\n");
@@ -369,6 +371,8 @@ static int enetc_imdio_create(struct enetc_pf *pf)
 		}
 	}
 
+	enetc_mdio_update_mdc_clk(bus, is_enetc_rev1(pf->si) ? 400000000 : 333333333);
+
 	err = mdiobus_register(bus);
 	if (err) {
 		dev_err(dev, "cannot register internal MDIO bus (%d)\n", err);
diff --git a/include/linux/fsl/enetc_mdio.h b/include/linux/fsl/enetc_mdio.h
index a6cf2d05bfd67..94d8f879fbdb1 100644
--- a/include/linux/fsl/enetc_mdio.h
+++ b/include/linux/fsl/enetc_mdio.h
@@ -33,6 +33,7 @@ struct enetc_hw;
 struct enetc_mdio_priv {
 	struct enetc_hw *hw;
 	int mdio_base;
+	int mdc_div;
 	struct regulator *regulator;
 };
 
@@ -45,6 +46,7 @@ int enetc_mdio_read_c45(struct mii_bus *bus, int phy_id, int devad, int regnum);
 int enetc_mdio_write_c45(struct mii_bus *bus, int phy_id, int devad, int regnum,
 			 u16 value);
 struct enetc_hw *enetc_hw_alloc(struct device *dev, void __iomem *port_regs);
+void enetc_mdio_update_mdc_clk(struct mii_bus *bus, unsigned long fallback_src_rate);
 
 #else
 
@@ -63,6 +65,9 @@ static inline int enetc_mdio_write_c45(struct mii_bus *bus, int phy_id,
 static inline struct enetc_hw *enetc_hw_alloc(struct device *dev,
 					      void __iomem *port_regs)
 { return ERR_PTR(-EINVAL); }
+static inline void enetc_mdio_update_mdc_clk(struct mii_bus *bus,
+					     unsigned long fallback_src_rate)
+{ }
 
 #endif
 
-- 
2.53.0


