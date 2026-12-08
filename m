Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5B3606A320
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 03:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQlqaAnP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkhKC646Hz2yjV;
	Wed, 09 Dec 2026 14:34:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=172.105.4.254 arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796768468;
	cv=pass; b=FMeHRwWXndhqnuddJFOPSi9Qa7QDnAzinR+tHQC0xcjP/5/O0qyGVRhMpR80Je7c0XCrMDA+ywmIgwLB23SvFtwhYgjmP9+hygvH3uoRgppJIw+PkCdhYWw7Qj2pOu+oFbUiXmr/Wl2crjOKNV+7AvSWRu55cWFKXybGDt622AxYi/JzJDb3FD+Jd6BhkOs/7P4mZvLWvwU7q5Q8CBHZbVRWOWbcAUd/bQSgPJe2y2AcctL/Cz7CCIZTCjSGkao67MOtz5FAjCH8HjB2AiFcy5K2wtliTyNJElPjOvId8SaIS7s12dNPO9hAZekm/Qf3DoHEiw2ZQGM9rKE50DCitQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796768468; c=relaxed/relaxed;
	bh=HV0MLaIjFOWIZBPT7MKWz9rS7dSdUDJIm5YPNuhmVjM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=EKqqaUi4icw3Crg6e2CzN3w9TM0VqE7VPabPCzQHoTt0QNFHzNIvLJ+s0jZZOPzsVfjDmrM7LUtiNvkva3xbevHY2BQccOkEbh7bzKRNlqR9Ujrq/2KTKuo12HIR6W7WqwH9cRxAXStxRMmlbm9EQOlHD5ASo/QbWMiHz/AxFIfpZ8aFSUZ+g09FMz1XaAbosQ7ym1h3bc2siYezllJzrcJniK0NClTZXGZ47tsF06eXzb1KMGdIyIPd0FnsiRAXALMGhPZ6im4UBEhlLz88HRhpIUgE0VbBb5p6wTPdkiMNJLBC3U+1ybgFBiruXriaNiRrfoVJy+S7sbxMCUJx2w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQlqaAnP; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+shen497.purdue.edu@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQlqaAnP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+shen497.purdue.edu@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkYMl5Hd7z2y8r
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 09:21:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C815060E45;
	Tue,  8 Dec 2026 22:21:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796768463;
	b=F4m8ygF6HBtxzMwtqSj/riuEZfbDq7aUyYusBosxGxDHOlF+HUR4FRui8B+FlQ++MdBV
	 7qS6ydAaViC4uxTHM/5rrvC4ivqQEhHFrWKglAG3CYAGtn4TFUNsGWI9uOLCehs+S3Ci1
	 HHMnuUBZpy3egA2pY/n/5ublMrKYi/GbL6PDrMHOqynCIIgj9D+r85OPv2MDoupm0IAzD
	 ETcVOmSqegZ8GLzMqaBjteKO2nGwmgz1dUfB5YiKRKmHk6Z4HLVSi5jM26wMi4q2sak4z
	 7FYxB76BbNqbHdIWozFFddJn5G94YTjG36UfpyDXFGz9AIuSq1xDVOGRHoJuulpcm3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768463;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HV0MLaIjFOWIZBPT7MKWz9rS7dSdUDJIm5YPNuhmVjM=;
	b=BlS2vgWvAjFOWN8pJcSeCGITydGb/LiWwcCqsKQ3yccSRStRtEs/SXBRoof2sZE2UHjF
	 mJCD4qcTtluk7dqwgv89oUXX+8vpmqbyE7P/VfJIfykvd9ZDGkG7mnIEA/T2AHQRYmuJS
	 sB/wONZMtU60J20ZX2OxGxV8RAhUuYoIv8F+kI477gs6wRMQs20lmK6LiYosNTQLgv2O4
	 CBOh/BwFBxqmGteJrMjduLHsK7ONjrQWjKRkkxNjCO9Jo+uNNzvW1QABQ/8oU7Ut5mVjH
	 8Zew2iP9l46JyO8CdDJvjmwwVUbq3zdFeTKhUPjRTwynPJ6OfZTNjiu6yC4SAkLEQ9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E94111F00A04;
	Tue,  8 Dec 2026 22:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768463;
	bh=HV0MLaIjFOWIZBPT7MKWz9rS7dSdUDJIm5YPNuhmVjM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dQlqaAnPOGuzSuAX9dlRMmqeAHt18KM0TyJJDIgEWpAO414/hE0uHEAEAx3k+AZ01
	 YU1p9eATQ18P08/1ZxOrrmtrzwiKpMXj8TOkAjfnWPpf4kcvslDDrNzU74EPAl6oiy
	 xmMRY8WPLpTW+1WY8EhYvyO2be6HmAM+se+KtlOch/yv2oFyC5DkjeGwXkTxCVVxuB
	 l7DKy6Q26IAgScHvA7moCtapxb9odX9WmaqbN43jin9zk4RJwVnBYqS7JuLS7avxtU
	 qeKiyNoif4NV9S5YPEZcS2FHfaPUQGvotsBCSiqD0p+hrgiU9nPVIguh4aEPvXtoZS
	 PfMG5lCG1YRIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 255F151603;
	Tue,  8 Dec 2026 22:21:02 +0000 (UTC)
From: Mingjie Shen via B4 Relay <devnull+shen497.purdue.edu@kernel.org>
Date: Tue, 08 Dec 2026 17:20:28 -0500
Subject: [PATCH] powerpc: Pass *p rather than its type to sizeof() and
 kzalloc_obj()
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
Message-Id: <20261208-powerpc-sizeof-ptr-v1-1-16c6044f2f44@purdue.edu>
X-B4-Tracking: v=1; b=H4sIAKuCGGsC/yXMQQ6CQAxA0auQrm0CJYh6FeOCKQXrgpm0qATC3
 R11+Rb/b+BiKg6XYgOTl7rGKaM6FMD3bhoFtc8GKulYUXnCFN9iidF1lThgmg1D4J5aqs/cNZD
 DZDLo8pteb3/7MzyE5+8J9v0DLtbiq3YAAAA=
X-Change-ID: 20261208-powerpc-sizeof-ptr-bbcd27239ca5
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Mingjie Shen <shen497@purdue.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796768461; l=4411;
 i=shen497@purdue.edu; s=20261208; h=from:subject:message-id;
 bh=UllNejsd0nCuQHwJX+i+8N8XblruZbFumou5yeuPQWc=;
 b=Sr3LUndp5L9oF7CloiOetC68E7KZOeCPe7oGB8YQozOludQPOjNJ9GLqrWWgU0PglK7YsxC2x
 kuPMoNxwkt0DNRGR+oi2+ONbaC3B59cbWYSd1eWeU6wZ78vi1MvFIdy
X-Developer-Key: i=shen497@purdue.edu; a=ed25519;
 pk=rs2rPQlpawFh2T+3EKQj3jd+QRFMHIBWwdxiQd1iiCA=
X-Endpoint-Received: by B4 Relay for shen497@purdue.edu/20261208 with
 auth_id=1790
X-Original-From: Mingjie Shen <shen497@purdue.edu>
Reply-To: shen497@purdue.edu
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mingjie Shen <shen497@purdue.edu>

Commit a0828cf57acc ("powerpc: Use sizeof(*foo) rather than
sizeof(struct foo)") converted one allocation in each of rack-meter.c,
pci-ioda.c and low_i2c.c, but missed other places in these files that
still name the type in sizeof() or kzalloc_obj():

- the size of the DMA buffer in rack-meter.c
- the memset() in pnv_ioda_free_pe() of pci-ioda.c
- two kzalloc_obj() calls and three memset() calls in low_i2c.c

Convert them too.

No functional change.

Signed-off-by: Mingjie Shen <shen497@purdue.edu>
---
 arch/powerpc/platforms/powermac/low_i2c.c | 10 +++++-----
 arch/powerpc/platforms/powernv/pci-ioda.c |  2 +-
 drivers/macintosh/rack-meter.c            |  6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/platforms/powermac/low_i2c.c b/arch/powerpc/platforms/powermac/low_i2c.c
index a175a32a222b..c10bafb5369b 100644
--- a/arch/powerpc/platforms/powermac/low_i2c.c
+++ b/arch/powerpc/platforms/powermac/low_i2c.c
@@ -569,7 +569,7 @@ static void __init kw_i2c_add(struct pmac_i2c_host_kw *host,
 {
 	struct pmac_i2c_bus *bus;
 
-	bus = kzalloc_obj(struct pmac_i2c_bus);
+	bus = kzalloc_obj(*bus);
 	if (bus == NULL)
 		return;
 
@@ -688,7 +688,7 @@ static int pmu_i2c_xfer(struct pmac_i2c_bus *bus, u8 addrdir, int subsize,
 	init_completion(&comp);
 
 	for (retry = 0; retry < 16; retry++) {
-		memset(req, 0, sizeof(struct adb_request));
+		memset(req, 0, sizeof(*req));
 		hdr->bus = bus->channel;
 		hdr->count = len;
 
@@ -737,7 +737,7 @@ static int pmu_i2c_xfer(struct pmac_i2c_bus *bus, u8 addrdir, int subsize,
 		return -EIO;
 
 	for (retry = 0; retry < 16; retry++) {
-		memset(req, 0, sizeof(struct adb_request));
+		memset(req, 0, sizeof(*req));
 
 		/* I know that looks like a lot, slow as hell, but darwin
 		 * does it so let's be on the safe side for now
@@ -850,7 +850,7 @@ static int smu_i2c_xfer(struct pmac_i2c_bus *bus, u8 addrdir, int subsize,
 	    ((!read) && len > SMU_I2C_WRITE_MAX))
 		return -EINVAL;
 
-	memset(cmd, 0, sizeof(struct smu_i2c_cmd));
+	memset(cmd, 0, sizeof(*cmd));
 	cmd->info.bus = bus->channel;
 	cmd->info.devaddr = addrdir;
 	cmd->info.datalen = len;
@@ -1220,7 +1220,7 @@ static void* pmac_i2c_do_begin(struct pmf_function *func, struct pmf_args *args)
 	 * near OOM that need to be resolved, the allocator itself should
 	 * probably make GFP_NOIO implicit during suspend
 	 */
-	inst = kzalloc_obj(struct pmac_i2c_pf_inst);
+	inst = kzalloc_obj(*inst);
 	if (inst == NULL) {
 		pmac_i2c_close(bus);
 		return NULL;
diff --git a/arch/powerpc/platforms/powernv/pci-ioda.c b/arch/powerpc/platforms/powernv/pci-ioda.c
index 728a5610d167..472f29c62b5d 100644
--- a/arch/powerpc/platforms/powernv/pci-ioda.c
+++ b/arch/powerpc/platforms/powernv/pci-ioda.c
@@ -188,7 +188,7 @@ void pnv_ioda_free_pe(struct pnv_ioda_pe *pe)
 	unsigned int pe_num = pe->pe_number;
 
 	WARN_ON(pe->pdev);
-	memset(pe, 0, sizeof(struct pnv_ioda_pe));
+	memset(pe, 0, sizeof(*pe));
 
 	mutex_lock(&phb->ioda.pe_alloc_mutex);
 	clear_bit(pe_num, phb->ioda.pe_alloc);
diff --git a/drivers/macintosh/rack-meter.c b/drivers/macintosh/rack-meter.c
index 26cb93191ede..0afa53472482 100644
--- a/drivers/macintosh/rack-meter.c
+++ b/drivers/macintosh/rack-meter.c
@@ -450,7 +450,7 @@ static int rackmeter_probe(struct macio_dev* mdev,
 	}
 
 	rm->dma_buf_v = dma_alloc_coherent(&macio_get_pci_dev(mdev)->dev,
-					   sizeof(struct rackmeter_dma),
+					   sizeof(*rm->dma_buf_v),
 					   &rm->dma_buf_p, GFP_KERNEL);
 	if (rm->dma_buf_v == NULL) {
 		printk(KERN_ERR
@@ -506,7 +506,7 @@ static int rackmeter_probe(struct macio_dev* mdev,
 	iounmap(rm->i2s_regs);
  bail_free_dma:
 	dma_free_coherent(&macio_get_pci_dev(mdev)->dev,
-			  sizeof(struct rackmeter_dma),
+			  sizeof(*rm->dma_buf_v),
 			  rm->dma_buf_v, rm->dma_buf_p);
  bail_free_samples:
 	free_page((unsigned long)rm->ubuf);
@@ -545,7 +545,7 @@ static void rackmeter_remove(struct macio_dev *mdev)
 
 	/* Free DMA */
 	dma_free_coherent(&macio_get_pci_dev(mdev)->dev,
-			  sizeof(struct rackmeter_dma),
+			  sizeof(*rm->dma_buf_v),
 			  rm->dma_buf_v, rm->dma_buf_p);
 
 	/* Free samples */

---
base-commit: 4de38631437e16bc20879135fe09902fec1e9d59
change-id: 20261208-powerpc-sizeof-ptr-bbcd27239ca5

Best regards,
--  
Mingjie Shen <shen497@purdue.edu>



