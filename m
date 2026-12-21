Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C19B606A685
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmwEmtcZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7KF368tz30Yb;
	Mon, 21 Dec 2026 17:15:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797833713;
	cv=none; b=ZG8lR478nGXqmU/U0VN9sEFZQx2Uy7HBNTHgp3TM1vgshzYInHWxbk7U0Fx8zWOs6Uw/znz0dTa6/eArZ7Yhm+Erc163b+N8DSqKErDDO31INmFbUtlHRV4RfwiDKAETnvvTrx9Pk7Bfn9y5raONgn9u+z6Ty3cSpxH6jb5qYTe3u0T9VidnFxAb4i+xd2hznXfKvhoQnhqRzuXut4CDY5febSrGXEcfZ0J6XyhBJY2TYAs3RlE0Yilo89lr1C6KgjcdF1J4/x1/NV8WWEpR+LstK24991Ge4STgkxP9OiAlhA2pybu1B+rHpApLWBxx4AUfFekMJyE9zjQbat0+zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797833713; c=relaxed/relaxed;
	bh=T1OZU7MfM1iDGGZc1Yzr9uzUan7eW68diW7i1RyrFgs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=C6UaBKXV4YFYEacx7IHDj9PVHosUpYoX1W/OusR1ikxZzr3SzSTaSYhcEKzhZ9CWDWFq6sY3TRpozQEHivG8aFKW36wkBhjqsd79b1wPX3eAFPHWfJwRVvHuH/E45aGozfJiOqLlb4DBK3X6zwfRRYPawgo6XDCcAhz665t9JYLjS+DykHUrAP6O7A+Yg59lgb56oyRTcK5PnWwd62sWrIQWQD0kTRRjH7Gx/7d/0+RQ1LK96qIcuq0u7kDoe0RH237PygSLn9R1CUvxJkpJbuJay3B6xLgG9mgBxc2N+gu9OY6cJE7/7y1D/c4WO3UwAe+JBJqfr/g3Fu1M7C0fYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmwEmtcZ; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmwEmtcZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7KD4RMFz30Wh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:15:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id A43D0612B9;
	Mon, 21 Dec 2026 06:15:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C2F4A1F000D9;
	Mon, 21 Dec 2026 06:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833710;
	bh=T1OZU7MfM1iDGGZc1Yzr9uzUan7eW68diW7i1RyrFgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmwEmtcZ2EIF6uy0/wv21A8SsOgYg5GhrhN0wp5GARY5nrgPyVMFnLIE1K30f/S5Q
	 AolikUMaP2WpE98SxhwqS+EyoHG4bRWItESp9hvhmH50gC1dGOMou7Iw324wIFo7Ee
	 HtaOGZ8gm1u8mFlYaQENP17pfu8AqP9XosHQYfrSOdNIQT+x++Pv+5mLzhv9CH/pe+
	 JYwHtNRHni+iK81tq42Dsqh2HIy6+63wfJD1pzJ1zH5kvTupRGMocSS8aqZ9GMAH3n
	 3VxbBOBfnmcrEdLuLFZxxhsXQnbBCcyxmayZoGW0vdnjhRhEKijSIpW8PU91zPtbZF
	 CKNCPJP3QjcpQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 7/7] tpm: tpm_tis: Defer the relinquish settling period
Date: Mon, 21 Dec 2026 08:14:22 +0200
Message-ID: <20261221061422.2218551-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

TPM_TIS_SETTLE_AFTER_RELINQUISH makes every locality release wait
for TPM_TIMEOUT, even if no command follows. Record the release time
and wait only for the remaining interval on the next request.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_tis_core.c | 10 +++++++++-
 drivers/char/tpm/tpm_tis_core.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 1eeee9327be3..e0abe352e8f1 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -167,7 +167,7 @@ static int __tpm_tis_relinquish_locality(struct tpm_tis_data *priv, int l)
 	tpm_tis_write8(priv, TPM_ACCESS(l), TPM_ACCESS_ACTIVE_LOCALITY);
 
 	if (test_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags))
-		tpm_msleep(TPM_TIMEOUT);
+		priv->relinquish_time = ktime_get();
 
 	return 0;
 }
@@ -191,6 +191,14 @@ static int __tpm_tis_request_locality(struct tpm_chip *chip, int l)
 	unsigned long stop, timeout;
 	long rc;
 
+	if (priv->relinquish_time) {
+		s64 remaining = TPM_TIMEOUT * USEC_PER_MSEC;
+
+		remaining -= ktime_us_delta(ktime_get(), priv->relinquish_time);
+		if (remaining > TPM_TIMEOUT_RANGE_US)
+			usleep_range(remaining - TPM_TIMEOUT_RANGE_US, remaining);
+	}
+
 	if (check_locality(chip, l))
 		return l;
 
diff --git a/drivers/char/tpm/tpm_tis_core.h b/drivers/char/tpm/tpm_tis_core.h
index 741130056876..8612f4d85bf1 100644
--- a/drivers/char/tpm/tpm_tis_core.h
+++ b/drivers/char/tpm/tpm_tis_core.h
@@ -35,6 +35,7 @@ struct tpm_tis_data {
 	struct tpm_chip *chip;
 	u32 did_vid;
 	struct mutex locality_count_mutex;
+	ktime_t relinquish_time;
 	unsigned int locality_count;
 	int locality;
 	int irq;
-- 
2.47.3


