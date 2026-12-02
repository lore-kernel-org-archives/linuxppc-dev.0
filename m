Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93727606A32F
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fG1L/QxG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflvt2FkZz3cPw;
	Thu, 03 Dec 2026 05:02:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::e4"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796234538;
	cv=none; b=TakoInmwDlt+Zb4lp7QmccMvVQCXMKO6+NldMRLuw1SNyyhFjhgt3uhvd1bAu7fFnYjRdVUyTE4DK2oJEMEAxY5HFYVP7biq1OmtueXTg+VcPFS24DF9YlEzoN2Cw/ntI7v8KRrH/JRLLUZXMuYUVxIj3stxrIYYBOjmdLRt2pRZ+Bg7vqKMcKHpH8jGj22mDWZ7rQ6wJ9TO7y1nT0Kd1yP1ZQJGbRar0rngjz6c00bWMOTAK06bYnIZVYNGzaJK0rrzHieAAIJhQuMkzM70byFXqapmj1jkw2siuXJ9EibNCbCabpTjJ+j5yPOZG8GKS/xGcXwQgBcMY61e6HBtFg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796234538; c=relaxed/relaxed;
	bh=1TnfL6gH1wqK4BJQqw+3nE1QE7bAZ4jlFPoMzIxtvhc=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type; b=gm3QCRTCRur8aiBmKUqRUphRI6S0Ji8MrtE4H17auX1njsc/JKCQ0aFyuP3FcXb7hmfFsZoRxRxvgw6rP9qkdhHRoa4YkyVGsQFFOVrkWay/h+adxZt+XaPxmO40V0AvqBPoj4foe2MKA0K92AAmBsdnjvgFgW01lomaeK4eaYx4zIkGK6VV17ziu8PYoPVlIIYOSo+PQaoLlN15InugOYibr6cr98Q+HYYMgpJQrvyM28SUdMCpEeHrIMpowcRJCdR5o/uh7pLwPwjJqfHBtT9CTK55/nMuHlcVHgDvR8WVpGi+pGTZF3VTddWrt0InIRba1TeqivRTjVayDBjP5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fG1L/QxG; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::e4; helo=mta0.migadu.com; envelope-from=bradley.morgan@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fG1L/QxG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::e4; helo=mta0.migadu.com; envelope-from=bradley.morgan@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-228.mta0.migadu.com [IPv6:2001:41d0:1004:224b::e4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflvn1zpsz3cPt
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 05:02:10 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=t9/9U8x+v1nBhRs2iwsonn4XDzO0hZkmQL4skXf8Gho=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796234511; v=1; x=1796839311;
 b=fG1L/QxGQULULWn0R4cVWxolA6DHH7gHWdL8UqF5xqkujz6jfmldMM/9MCijNIYeyxuJOO+k
 +i+0oSKGnS3rYpKB4yhOPQATcDGFBMLBFYgKK1Qf7WBsFILwqB9zhNxDk2ckNRYlqig7FcIf4AL
 zQW+QxCJQoca7qyKNdIhB1zo=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id bde6d26c22a00421;
	Wed, 02 Dec 2026 18:01:51 +0000
X-Mizu-Trace-ID: bde6d26c22a00421
X-Migadu-Flow: FLOW_OUT
Date: Wed, 02 Dec 2026 18:01:48 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Athira Rajeev <atrajeev@linux.ibm.com>, acme@kernel.org, jolsa@kernel.org,
 adrian.hunter@intel.com, james.clark@linaro.org, tmricht@linux.ibm.com,
 maddy@linux.ibm.com, irogers@google.com, namhyung@kernel.org
CC: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 atrajeev@linux.ibm.com, hbathini@linux.vnet.ibm.com, tejas05@linux.ibm.com,
 tshah@linux.ibm.com, sashiko-bot@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_V3_1/2=5D_perf_disasm_powerpc=3A_Don=27t?=
 =?US-ASCII?Q?_use_a_string_literal_as_the_instruction_name?=
In-Reply-To: <20261202172048.99786-1-atrajeev@linux.ibm.com>
References: <20261202172048.99786-1-atrajeev@linux.ibm.com>
Message-ID: <7318031F-6A73-47F6-93D6-0E3DBC2F15E4@linux.dev>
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
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2 December 2026 17:20:47 GMT, Athira Rajeev <atrajeev@linux.ibm.com>
wrote:
>When the disassembler isn't used, disasm_line__parse_powerpc() sets the
>instruction name to the string literal "".  That name is owned by the
>disasm_line: disasm_line__free() does zfree(&dl->ins.name), and
>check_ppc_insn() replaces it with a strdup()ed name when the raw
>instruction is a memory or arithmetic one.
>
>For instructions that check_ppc_insn() doesn't name, the literal is
>passed to free(), which makes glibc abort with "free(): invalid
>pointer".
>
>Use a heap allocated empty string instead, so the name is always
>something that can be freed.  This also allows check_ppc_insn() to free
>the previous name before replacing it, which is done in a follow up
>patch to avoid leaking it.  Also free *namep if strndup() fails during
>raw instruction parsing to avoid leaking it on error.
>
>Fixes: 06dd4c5a561c ("perf annotate: Add disasm_line__parse() to parse raw instruction for powerpc")
>Reported-by: sashiko-bot@kernel.org

Cheers, the whole series gets

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

Tested-by: Bradley Morgan <bradley.morgan@linux.dev> # Power10


>Signed-off-by: Athira Rajeev <atrajeev@linux.ibm.com>
>---
>Changelog:
>V3 : Free *namep (dl->ins.name) if strndup() fails to avoid leaking
>     it on error (reported by Sashiko).
>V2 : Use strdup("") instead of string literal "" in
>     disasm_line__parse_powerpc() so disasm_line__free() does not
>     trigger an invalid free() (reported by Sashiko).
>
> tools/perf/util/disasm.c | 17 +++++++++++++----
> 1 file changed, 13 insertions(+), 4 deletions(-)
>
>diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
>index 5b9bc94be55e..169fc5acbfc5 100644
>--- a/tools/perf/util/disasm.c
>+++ b/tools/perf/util/disasm.c
>@@ -908,14 +908,23 @@ static int disasm_line__parse_powerpc(struct disasm_line *dl, struct annotate_ar
> 	if (name_raw_insn[0] == '\0')
> 		return -1;
> 
>-	if (disasm)
>+	if (disasm) {
> 		ret = disasm_line__parse(name, namep, rawp);
>-	else
>-		*namep = "";
>+	} else {
>+		/*
>+		 * The name is freed in disasm_line__free() and may be replaced
>+		 * by check_ppc_insn(), so it must be heap allocated.
>+		 */
>+		*namep = strdup("");
>+		if (*namep == NULL)
>+			return -1;
>+	}
> 
> 	tmp_raw_insn = strndup(name_raw_insn, 11);
>-	if (tmp_raw_insn == NULL)
>+	if (tmp_raw_insn == NULL) {
>+		zfree(namep);
> 		return -1;
>+	}
> 
> 	remove_spaces(tmp_raw_insn);
> 
>

--- Thanks!

